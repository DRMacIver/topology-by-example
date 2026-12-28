---
name: Disjoint closed bands in a T₁ cut-point space
kind: general
concerns:
  properties: [t1, cut-point-space]
status: lean
lean: TopologyByExample.CutPointSpace.closed_bands
---
## Statement

Every [$T_1$](../properties/t1.md)
[cut-point space](../properties/cut-point-space.md) $X$ admits a
nonempty family of closed sets with nonempty interior such that each
member contains two disjoint members.

## Proof

Fix a root $r$. For each $p\ne r$ split $X\setminus\{p\}$ into
nonempty disjoint open sets $U_p,V_p$ with $r\in U_p$. Write
$D_p=V_p\cup\{p\}$ and $E_p=U_p\cup\{p\}$. These closed sets are
connected. Indeed, if one of them split into two nonempty closed parts,
adjoining the other set to the part containing $p$ would separate $X$.
Write $p\prec q$ when $q\in V_p$. Then $E_p\subseteq U_q$ by
connectedness, so $D_q\subseteq V_p$. In particular $\prec$ is transitive.

For $p\prec q$ take the band $F(p,q)=D_p\cap E_q$. It contains
$V_p\cap U_q$, a nonempty open set because $V_p$ and $U_q$ cover
the connected space. There is at least one such pair since removing
the root disconnects $X$ and $V_p$ is always nonempty.

If some $c\in V_p\cap U_q$ fails $c\prec q$, then $D_c$ misses $q$
and meets $U_q$, so connectedness gives $D_c\subseteq U_q$.
Thus $D_c\subseteq F(p,q)$. Successively choose
$c\prec d\prec e\prec f$. Then $F(c,d)$ and $F(e,f)$ are contained
in $D_c$ and disjoint since $D_e\subseteq V_d$.

Otherwise choose $c\in V_p\cap U_q$ and then $d\in V_c\cap U_q$.
The second point belongs to $V_p\cap U_q$, so
$p\prec c\prec d\prec q$. The bands $F(p,c)$ and $F(d,q)$ are
disjoint and contained in $F(p,q)$. $\blacksquare$
