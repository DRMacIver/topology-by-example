"""Experimental calculations for a single inclusion of a subspace Y in a space X."""

REL = ('open', 'closed', 'dense', 'nowhere-dense', 'locally-closed', 'compact-closure', 'proper')
CORE = ('empty-space-property', 'subsingleton', 'finite', 'discrete', 't0', 't1', 't2',
        'compact', 'connected')


def coordinates(props):
    """Keep both copies, including the possible failure of a hereditary property only on X."""
    return [s + p for s in ('X.', 'Y.') for p in props] + list(REL)
