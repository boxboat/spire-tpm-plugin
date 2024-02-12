FROM --platform=${BUILDPLATFORM} golang:1.21-alpine3.19 as build

ARG BINARY
ARG TARGETOS
ARG TARGETARCH

ENV binary_env=$binary

RUN apk --no-cache add make perl-utils && \
    mkdir /app

WORKDIR /app
COPY . .

RUN make release

FROM --platform=${TARGETPLATFORM} alpine:3.19

WORKDIR /app

ARG BINARY
ENV BINARY_ENV=${BINARY}
ARG TARGETOS
ARG TARGETARCH


COPY --from=build /app/build/${TARGETOS}/${TARGETARCH}/${BINARY_ENV} ./${BINARY_ENV}

ENTRYPOINT ./${BINARY_ENV}
