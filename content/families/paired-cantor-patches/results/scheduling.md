---
name: 'Fresh codes for all requests'
order: 4
status: lean
lean: TopologyByExample.TwinPatches.schedule
---
## Statement

Enumerate the requests by the initial ordinal of $\mathfrak c$.
At every stage $d$ choose two codes $a_d,r_d$, all chosen codes distinct.
For an eligible request $a_d$ belongs to its target. Both chosen codes
avoid the input codes of all requests up to and including $d$.
In particular any input with code $a_e$ at stage $d$ has $e<d$.

## Proof

There are $\mathfrak c$ requests since each is a countable array
of points and labels, and the constant arrays already give that many.
At stage $d$ the input codes mentioned so far have cardinality
at most $(|d|+1)\cdot\aleph_0<\mathfrak c$.
The earlier choices also exclude fewer than $\mathfrak c$ codes.

The target is closed in Cantor space. If uncountable it contains
a copy of Cantor space by the perfect set theorem, so has size
$\mathfrak c$. Use this target in that case and the whole Cantor
space otherwise. Two fresh codes can be chosen in the allowed set.
Reserve $r_d$ for isolated twins. If $e\ge d$ then $a_e$ avoids
every input code from stage $d$, proving the last assertion. $\blacksquare$
