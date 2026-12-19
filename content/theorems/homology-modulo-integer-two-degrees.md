---
name: Homology modulo an integer from two consecutive integral homology groups
kind: general
concerns:
  properties: [finitely-generated-homology, torsion-free-homology, acyclic, rationally-acyclic]
status: lean
lean: TopologyByExample.CWComplexes.PrimeCoefficients.product_equiv
---
## Statement

Let $X$ be any space, $m$ a positive integer and $n\ge 0$.
Write $H_i=H_i(X;\mathbb Z)$ and $H_i[m]=\{a\in H_i:ma=0\}$.
There is a bijection of sets
$$
  H_n[m]\times (H_{n+1}/mH_{n+1})
  \longrightarrow H_{n+1}(X;\mathbb Z/m\mathbb Z).
$$

## Proof

For each $a\in H_n[m]$, choose an integral cycle $u_a$ representing
$a$ and an integral chain $b_a$ with $\partial b_a=mu_a$.
For each $c\in H_{n+1}/mH_{n+1}$, choose an integral cycle $z_c$
whose class represents $c$. Send $(a,c)$ to the class of $b_a+z_c$
modulo $m$.

If two such classes agree, lift a chain witnessing their equality
to an integral chain $w$. For some integral chain $v$ we have
$$
  b_a+z_c-b_{a'}-z_{c'}=\partial w+mv.
$$
Taking boundaries and cancelling $m$ in the free chain group gives
$u_a-u_{a'}=\partial v$. Thus $a=a'$, so $v$ is a cycle and the
displayed equation yields $c=c'$.

Conversely, lift any cycle modulo $m$ to an integral chain $t$.
Then $\partial t=mu$ for a cycle $u$, since integral chains have
no torsion. Put $a=[u]$, which is killed by $m$, and choose $v$ with
$\partial v=u-u_a$. The integral cycle $t-b_a-mv$ represents a
class $c$ modulo $mH_{n+1}$. Thus $b_a+z_c$ represents the given
class modulo $m$. $\blacksquare$
