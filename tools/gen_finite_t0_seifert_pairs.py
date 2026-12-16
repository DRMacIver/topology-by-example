"""Check the oriented tetrahedron pairs of the archived 80-point order."""

from collections import defaultdict
from textwrap import fill

from gen_finite_t0_seifert_links import incidence


def positive_flags(ridges):
    adj = defaultdict(list)
    for r, (a, b) in ridges.items():
        assert [a.index(v) for v in r] == [b.index(v) for v in r]
        adj[a].append(b)
        adj[b].append(a)
    queue = [min(adj)]
    signs = {queue[0]: 1}
    for t in queue:
        for u in adj[t]:
            if u not in signs:
                signs[u] = -signs[t]
                queue.append(u)
            assert signs[u] == -signs[t]
    assert signs.keys() == adj.keys()
    return sorted(t for t in signs if signs[t] == 1)
