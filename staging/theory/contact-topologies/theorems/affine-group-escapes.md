---
name: 'The affine group of a countably infinite field acts sparsely and escapes'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.AffineProfile.escaping
---
## Statement

Let $K$ be a countably infinite field, and let $\mathrm{Aff}(K)$ be the
group of maps $x\mapsto\alpha x+\beta$ of $K$ with $\alpha,\beta\in K$ and
$\alpha\ne0$. Then $\mathrm{Aff}(K)$ is countable and transitive on $K$.
There is an infinite set $D\subseteq K$ in which each element other than the
identity has only finitely many fixed points. The action
[escapes](escaping-colour-sequence.md) at some point of $K$.

## Proof

The group is countable since $K$ is, and translations make it transitive.
An affine map other than the identity has at most one fixed point, so $D=K$
will do.

We show that the action escapes at $0$. Let $A\subseteq\mathrm{Aff}(K)$ and
$E,S\subseteq K$ be finite, and write $a(x)=\alpha_ax+\beta_a$ for
$a\in A$. We look for $g$ of the form $g(x)=sx+r$ with $s\ne0$, so that
$g^{-1}(0)=-r/s$. Choose $s\ne0$ such that, for all $a,b\in A$ and all
distinct $x,y\in E$,
$$
\alpha_as+1\ne0,\qquad
\alpha_a(x-y)s+\beta_a-\beta_b\ne0 .
$$
Each condition excludes one value of $s$. Then choose $r$ with the following
properties for all $a,b\in A$, $x,y\in E$ and $f\in S$.

* $r+sf\ne0$, that is, $g^{-1}(0)\ne f$.
* $\alpha_ar+\alpha_asx+\beta_a\ne f$, that is, $ag(x)\ne f$.
* $(\alpha_as+1)r+s(\alpha_asx+\beta_a)\ne0$, that is,
  $ag(x)\ne g^{-1}(0)$.
* If $\alpha_a\ne\alpha_b$ then
  $(\alpha_a-\alpha_b)r+\alpha_asx+\beta_a-\alpha_bsy-\beta_b\ne0$, that is,
  $ag(x)\ne bg(y)$.

Each of these excludes one value of $r$, so such an $r$ exists.

It remains to check the last condition for escape. Suppose $ag(x)=bg(y)$
with $a,b\in A$ and $x,y\in E$. By the choice of $r$ we have
$\alpha_a=\alpha_b$, so $\alpha_a(x-y)s+\beta_a-\beta_b=0$. By the choice of
$s$ we have $x=y$, and then $\beta_a=\beta_b$. Hence $a(x)=b(y)$.
$\blacksquare$
