---
name: Enumerating the leaves
status: lean
lean: TopologyByExample.MarkedScottSum.mem_support
order: 1
---
## Statement

Write $b_0=c$ and $b_{i+1}=t_i$. With the pairing of indices from the
definition, put $f_{0,i}(x)=x$ and
$$
f_{n+1,\langle i,j\rangle}(x)=f_{n,j}(b_i(x)).
$$
Then $a\in L_n(x)$ if and only if $f_{n,i}(x)=a$ for some $i$.

## Proof

At depth zero the list repeats $x$. At each subsequent depth the pairs
of indices run through all children and all the leaves already listed
for each child. This gives exactly the union defining the support.
$\blacksquare$
