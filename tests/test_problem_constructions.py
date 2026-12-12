from topology_by_example.problem_constructions import rules
from topology_by_example.reconstruction import propagate


def consequences(*props):
    return propagate(list(rules()), [(p, True) for p in props])


def test_distinct_carriers_and_square_projections():
    assert ('@cp/t2', True) in consequences()
    assert ('t2', True) not in consequences()
    assert ('lindelof', True) not in consequences('@cp/lindelof')
    assert ('lindelof', True) in consequences('@square/lindelof')
    assert ('@square/lindelof', True) not in consequences('lindelof')
    assert ('@cp/lindelof', True) in consequences('countable')
    assert ('@square/countably-paracompact', False) in consequences('@square/dowker')


def test_map_and_subspace_quantifiers_and_bound_direction():
    assert ('@map/onto', True) in consequences('homogeneous')
    assert ('homogeneous', True) not in consequences('@map/onto')
    assert ('hereditarily-lindelof', True) in consequences('@subspaces/lindelof')
    assert ('@subspaces/lindelof', True) not in consequences('lindelof')
    assert ('@topCellularity/continuum', True) in consequences('countable-chain-condition')
    assert ('countable-chain-condition', True) in consequences('@topCellularity/omega')
    assert ('countable-chain-condition', True) not in consequences('@topCellularity/continuum')
