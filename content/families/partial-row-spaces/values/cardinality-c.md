---
property: cardinality-c
value: true
when: [full, omega-one]
status: lean
lean: TopologyByExample.InitialRows.size_full_rows
lean_proof: "TopologyByExample.InitialRows.size_full_rows h_full h_omega_one.1 h_omega_one.2.2 (Cardinal.aleph0_lt_aleph_one.trans_eq h_omega_one.2.1.symm)"
---
The prefixes whose domain has order type $\omega$ realise every
binary sequence, giving at least $\mathfrak c$ points. Each domain
is countable, so it gives at most $\mathfrak c$ prefixes. There are
only $\aleph_1\le\mathfrak c$ possible domains. $\blacksquare$
