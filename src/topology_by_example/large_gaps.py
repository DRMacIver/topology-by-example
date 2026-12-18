"""Unwitnessed conjunctions of signed properties, ranked by the rows they affect."""


def maximal_gaps(properties, rows, witnesses, minimum):
    """Return one sign list per inclusion-maximal unwitnessed support of size >= minimum.

    Each row is a mask of true properties. Each witness is a pair of masks
    (true, false), possibly partial. A witness only covers a conjunction if
    *all* the signs are known on that witness. The keys of the result are
    masks of indices into rows. Supports can overlap.

    A conjunction corresponds to the intersection of its sign columns. Keep
    both witnesses (low bits) and rows (high bits) in the intersection. Every
    unwitnessed refinement has to exclude a chosen surviving witness, so it
    suffices to branch on the single signs that exclude that witness. This
    also means that equal intersections can share their entire search, even
    if reached by different lists of signs. Once no witness remains, further
    refinements cannot contribute a larger support.
    """
    if minimum < 1:
        raise ValueError("minimum must be positive")
    if len(rows) < minimum:
        return {}
    patterns = sorted(set(witnesses))
    n = len(patterns)
    known = (1 << n) - 1
    patterns.extend((row, ~row) for row in rows)
    full = (1 << len(patterns)) - 1
    columns = {}
    for i, prop in enumerate(properties):
        bit = 1 << i
        for side, sign in enumerate((prop, "~" + prop)):
            mask = int("".join("1" if p[side] & bit else "0" for p in reversed(patterns)), 2)
            if mask != full and (mask >> n).bit_count() >= minimum:
                columns.setdefault(mask, sign)

    seen = set()
    leaves = {}

    def visit(mask, choices, path):
        if mask in seen:
            return
        seen.add(mask)
        surviving = mask & known
        if not surviving:
            leaves[mask >> n] = path
            return
        options = {}
        for column, sign in choices:
            child = mask & column
            if child != mask and (child >> n).bit_count() >= minimum:
                options.setdefault(child, sign)
        ordered = sorted(options.items(), key=lambda pair: -(pair[0] >> n).bit_count())
        # Prefer witnesses agreeing with the most common signs, to cut branching.
        for child, _ in ordered:
            if child & surviving:
                surviving &= child
        pivot = surviving & -surviving
        for child, sign in ordered:
            if not child & pivot:
                visit(child, ordered, (*path, sign))

    visit(full, columns.items(), ())
    seen.clear()
    # A superset must contain the first row of this support. Check only
    # those earlier supports, then index this support under all its rows.
    maximal = {}
    index = {}
    masks = {sign: column for column, sign in columns.items()}
    for hits in sorted(leaves, key=int.bit_count, reverse=True):
        if any(hits & other == hits for other in index.get(hits & -hits, ())):
            continue
        rest = hits
        while rest:
            bit = rest & -rest
            index.setdefault(bit, []).append(hits)
            rest -= bit
        # Removing a sign may bring back a partial witness even if the
        # matching unresolved rows do not change. Check the entire mask.
        group = list(leaves[hits])
        for sign in leaves[hits]:
            without = full
            for other in group:
                if other != sign:
                    without &= masks[other]
            if without == hits << n:
                group.remove(sign)
        maximal[hits] = tuple(group)
    return maximal
