---
name: 'There are at most $\aleph_2$ conditions in the comparison forcing'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.size
---
## Statement

Let $M$ be a transitive model of ZFC, $\kappa=\omega_2^M$ and
$e:\kappa\times\omega\to\kappa$ a map in $M$. Write
$e_i(j)=e(i,j)$ and $L_i=e_i[\omega]$. No assumptions on the
lists are needed to define the following
[forcing](../glossary/forcing.md) $P(e)$.

A condition $p$ is a finite partial function
$\kappa\times\kappa\times\omega\rightharpoonup\omega$. Call the
third coordinate its *tag*. Use three tags for tests, upper bounds
and delays, respectively, writing
$$
 T_p(i,n)=p(i,n,0),\qquad U_p(s,k)=p(s,k,1),\qquad
 D_p(i,s)=p(i,s,2).
$$
Here $i,s<\kappa$ and $n,k<\omega$. The following are the only
restrictions on the entries.

* If $s\in L_i$ and $D_p(i,s)=w$, then $e_i(j)=s$ for some $j<w$.
* If $s\notin L_i$ and both entries are present with
  $U_p(s,k)<T_p(i,n)$, the table must contain a delay witnessing
  at least one of
  $$
   n<D_p(i,s)
   \qquad\text{or}\qquad
   \bigl(n\ne k\ \text{and}\ D_p(i,e_s(k))\le n\bigr).
  $$

In particular a missing delay cannot witness an inequality.
Tags above $2$, and entries with tags $0,1$ whose second coordinate
is outside $\omega$, are unrestricted. Order the conditions by
extension, so $q\le p$ if $q\supseteq p$. The empty table is the
greatest condition. The *support* of $p$ consists of all labels
appearing in either of the first two coordinates of any entry.

There is an injection of $P(e)$ into $\kappa$ in $M$.

## Proof

Code an entry $p(x,y,r)=w$ by $((x,y),(r,w))$. All codes belong to
$$
 E=(\kappa\times\kappa)\times(\omega\times\omega).
$$
Each code belongs to $M$ by transitivity and pairing. The finite
sets of codes belong to $M$ by pairing and union.
Being single-valued and satisfying the two restrictions can be
checked in $M$ using only the entries, the given lists and their
index sets. Separation on $[E]^{<\omega}$ therefore gives the set
of conditions in $M$.

In $M$ the set $E$ has cardinality $\aleph_2$. For each positive
integer $r$ so does $E^r$, and the union over all finite lengths
still has size $\aleph_2$. Well-order $E$ and send each condition
to the increasing enumeration of its codes, including the empty
enumeration. This gives the desired injection. $\blacksquare$
