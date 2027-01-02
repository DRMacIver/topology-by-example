---
name: 'The projective group of a line acts sparsely and escapes'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.ProjectiveAction.escaping
---
## Statement

Let $K$ be a countable algebraically closed field of characteristic other
than $2$. The group $\mathrm{PGL}_2(K)$ of
[projective permutations](projective-line-permutations.md) is countable and
transitive on the projective line $P(K)$. There is an infinite set
$D\subseteq P(K)$ in which each element other than the identity has only
finitely many fixed points. The action
[escapes](escaping-colour-sequence.md) at some point of $P(K)$.

## Proof

A projective permutation is given by four elements of $K$, so the group is
countable. It is [doubly transitive, and $D=P(K)$ will do](projective-line-permutations.md).

We show that the action escapes at $\infty$. Let
$A\subseteq\mathrm{PGL}_2(K)$ and $E,S\subseteq P(K)$ be finite. For
$r,s\in K$ let
$$
\tau_r(x)=x+r,\qquad \sigma_s(x)=\frac1{s+x},\qquad g=\tau_r\sigma_s .
$$
Then $\sigma_s(\infty)=0$ and $\sigma_s(-s)=\infty$, so
$g^{-1}(\infty)=-s$. For $x\in K$ we have $\sigma_s(x)=\sigma_x(s)$. If
$\sigma_s(x)\ne\infty$, then $ag(x)=a(\sigma_s(x)+r)=a_x(r)$ for the
projective permutation $a_x=a\tau_{\sigma_s(x)}$, which depends on $s$.

*Claim: for all $a,b\in A$ and $x,y\in E$ and all but finitely many $s$, if
$\sigma_s(x),\sigma_s(y)\ne\infty$ and $a_x=b_y$, then $a(x)=b(y)$.* Suppose
$a_x=b_y$. Evaluating at $\infty$ gives $a(\infty)=b(\infty)$, so we may
assume this. Evaluating at $0$ gives $a\sigma_s(x)=b\sigma_s(y)$. We show that
with finitely many exceptions for $s$ this forces $x=y$. Then
$\tau_{\sigma_s(x)}=\tau_{\sigma_s(y)}$, so $a=b$ and $a(x)=b(y)$.

* If $x=y=\infty$ there is nothing to prove.
* If $x=\infty\ne y$, then $a(0)=b\sigma_y(s)$ holds for at most one $s$.
  The same argument applies if $y=\infty\ne x$.
* Let $x,y\in K$. The equation is $a\sigma_x(s)=b\sigma_y(s)$. If
  $a\sigma_x\ne b\sigma_y$, it holds for
  [finitely many $s$](projective-line-permutations.md). If
  $a\sigma_x=b\sigma_y$, evaluate both at $-x$. This gives
  $b(\infty)=a(\infty)=b\sigma_y(-x)$, so $\sigma_y(-x)=\infty$ and $x=y$.

Choose $s$ outside the finitely many exceptions in the claim, with
$-s\notin S$ and with $\sigma_s(x)\ne\infty$ for all $x\in E$. Then choose
$r\in K$ such that, for all $a,b\in A$ and $x,y\in E$,

* $a_x(r)\notin S\cup\{-s\}$, and
* $a_x(r)\ne b_y(r)$ if $a_x\ne b_y$.

Each condition excludes finitely many $r$. So $g^{-1}(\infty)\notin S$, and
$ag(x)$ is neither in $S$ nor equal to $g^{-1}(\infty)$. If $ag(x)=bg(y)$,
then $a_x=b_y$, so $a(x)=b(y)$. $\blacksquare$
