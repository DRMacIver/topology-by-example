---
name: 'Reserving codes for all requests'
order: 7
status: lean
lean: TopologyByExample.FibrePatches.schedule
---
## Statement

Fix a countable dense set $D$ of codes. List the eligible requests
in $\mathfrak c$ stages. At stage $\xi$ choose two target codes
$a_0,a_1$ in the sense of [the definition](../index.md) and
two further codes $r_\xi,s_\xi$, distinct from each other and from
both targets. The four codes can avoid $D$, every code in the rows
up to and including this stage, and all earlier choices of codes.

## Proof

There is at least one request, using distinct labels and a dense
sequence in $D$ repeated identically on the two sides. There are
at most $\mathfrak c$ requests because only the labels and countably
many entries need to be listed. The injections witnessing eligibility
can be chosen afterwards. Use repetitions if needed.

At each stage the excluded set $E$ has cardinality at most
$\max(\aleph_0,|\xi|)<\mathfrak c$. For the current request
choose $t\notin g_0^{-1}(E)\cup g_1^{-1}(E)$. Both inverse images
have cardinality less than $\mathfrak c$ by injectivity. Put
$a_b=g_b(t)$, then choose the two further codes outside
$E\cup\{a_0,a_1\}$. The target codes may coincide when the two
labels differ. $\blacksquare$
