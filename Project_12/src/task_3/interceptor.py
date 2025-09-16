from mitmproxy import http, ctx

class FormLogger:
    def request(self, flow: http.HTTPFlow):
        if flow.request.method == "POST":
            try:
                ctx.log.info(flow.request.urlencoded_form)
            except Exception:
                pass

addons = [FormLogger()]
