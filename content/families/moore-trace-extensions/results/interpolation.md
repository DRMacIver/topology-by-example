---
name: 'Interpolation with finitely many exceptional integers'
order: 9
status: lean
lean: TopologyByExample.MooreTraces.Data.shrink
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.5, p. 154'
    note: 'The finite corrections here are made during interpolation.'
---
## Statement

Let $(V_q)$ be a family of basic open sets indexed by
a densely ordered linear order, with
$\overline{V_r}^{\,X}\subseteq V_s$ whenever $r<s$.
Call a pair $(C,U)$ *admissible* if $C$ is closed in $Y$,
$U$ is open in $Y$, $C\subseteq U$ and for some $r<s$
both conditions hold.

* $C\setminus\overline{V_r^0}^{\,Y}$ is a finite set of integers.
* $V_s^k\subseteq U$ for some $k$.

For every admissible pair there is an open $W$ with both
$(C,W)$ and $(\overline W^{\,Y},U)$ admissible.

## Proof

Choose $r<t<s$. By [trimming twice](trimming.md) choose
$m,\ell$ with
$$
 \overline{V_r^\ell}^{\,Y}\subseteq V_t^m,\qquad
 \overline{V_t^m}^{\,Y}\subseteq V_s^k.
$$
By the [closure formula](closure.md),
$\overline{V_r^0}^{\,Y}\setminus\overline{V_r^\ell}^{\,Y}$
consists of integers below $\ell$.
Thus $G=C\setminus V_t^m$ is a finite set of integers and
is clopen in $Y$. Put $W=V_t^m\cup G$.
It is open, contains $C$, and its closure lies in $U$.
The required witnesses are $r<t$ and $t<s$. $\blacksquare$
