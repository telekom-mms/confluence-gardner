ARG  DISTROLESS_IMAGE=gcr.io/distroless/base@sha256:923cd61432dc06a56a66d41059814c462411d341c2e5aec92f3f281667a6dd69

# using base nonroot image
# user:group is nobody:nobody, uid:gid = 65534:65534
FROM ${DISTROLESS_IMAGE}

# Copy our static executable
COPY confluence-gardner /confluence-gardner

# Run the hello binary.
ENTRYPOINT ["/confluence-gardner"]
