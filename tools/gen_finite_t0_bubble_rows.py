"""Realise the two rigid profiles of the 84-point acyclic order."""


from gen_finite_t0_acyclic84 import ORDER, finite, compact
from gen_finite_t0_paired_orders import separate


def rows():
    return {2081956032: ORDER, 2081957056: separate(ORDER)}
