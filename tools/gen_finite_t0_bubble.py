"""Find a twisted mod-three cocycle on the archived 84-point order."""


from gen_finite_t0_acyclic84 import ORDER, finite, pi, presentation


def labels():
    edges = pi.edge_list(ORDER)
    return dict(zip(edges, map(tuple, presentation().tietze.fwd), strict=True))


def flags(edges):
    above = [[] for _ in ORDER]
    for a, b in edges:
        above[a].append(b)
    for a, b in edges:
        for c in above[b]:
            for d in above[c]:
                yield a, b, c, d


def weights():
    """Eliminate in lexicographic order, then turn on one free coordinate."""
    words = labels()
    basis = {}
    for t in flags(words):
        # The first face changes the initial vertex, hence the sheet.
        assert words[t[:2]] in ((), (5,))
        row = {t[:i] + t[i+1:]: (-1)**i for i in range(4)}
        if words[t[:2]]:
            row[t[1:]] = -1
        while row:
            pivot = max(row)
            factor = row[pivot]
            if pivot not in basis:
                basis[pivot] = {k: factor * v % 3 for k, v in row.items()}
                break
            for k, v in basis[pivot].items():
                row[k] = (row.get(k, 0) - factor * v) % 3
                if not row[k]:
                    del row[k]

    # This free coordinate pairs nontrivially with the octahedron.
    result = {(19, 51, 74): 1}
    for key, row in sorted(basis.items()):
        value = -sum(result.get(k, 0) * v for k, v in row.items()) % 3
        if value:
            result[key] = value
    return result
