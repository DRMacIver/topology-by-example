---
name: 'Diamond gives a list predicting every table of choices'
status: lean
axioms: [diamond]
lean: TopologyByExample.Alpha.Rothberger.exists_predictor
order: 1
---
## Statement

A *table* assigns a set $T(n,s,F)\subseteq D$ to each $n\in\mathbb N$
and finite $s\subseteq\omega_1$, $F\subseteq D$. Under
[diamond](../../../axioms/diamond.md) there is a list
$(E^\alpha)_{\alpha<\omega_1}$ of sequences of subsets of $D$
such that for each table $T$ there are arbitrarily large
$\alpha<\omega_1$ satisfying both conditions below.

* For each $n$, $E^\alpha_n=T(n,s,F)$ for some $s,F$.
* For every finite $s\subseteq\alpha$ and $F\subseteq D$, some $n$
  satisfies $E^\alpha_n=T(n,s,F)$.

## Proof

For each $\alpha$ enumerate the pairs $(s,F)$ with $s\subseteq\alpha$
and $F\subseteq D$ finite as $(s^\alpha_m,F^\alpha_m)_{m\in\mathbb N}$.
By [CH](../../../theorems/diamond-implies-ch.md) fix an injective code
$c(n,m,\eta,V)<\omega_1$ for two natural numbers, a countable ordinal
and a subset of $D$. Let $(B_\alpha)$ be a diamond sequence.

*Decoding the list.* To define $E^\alpha_n$, seek $\eta<\alpha$,
$m\in\mathbb N$ and $V\subseteq D$ satisfying
$$
(s^\eta_m,F^\eta_m)=(s^\alpha_n,F^\alpha_n)
\quad\text{and}\quad
c(n,m,\eta,V)\in B_\alpha.
$$
Use any such $V$, or $\varnothing$ if there is none.

*Correct guesses.* For a given $T$ let $B$ consist of the codes
$$
c(n,m,\eta,T(n,s^\eta_m,F^\eta_m)).
$$
The nonzero limit ordinals $\alpha$ for which all these codes with
$\eta<\alpha$ lie below $\alpha$ form a club. Indeed, starting above
any prescribed bound, repeatedly increase a countable ordinal to
exceed all codes using smaller $\eta$. There are only countably many
such codes at each step. The supremum after $\omega$ steps has the
desired property, which is also preserved at suprema of nonempty
bounded families of such ordinals.

Take arbitrarily large $\alpha$ in this club with
$B_\alpha=B\cap\alpha$. Since $\alpha$ is a limit, every finite
$s^\alpha_n$ is contained in some $\eta<\alpha$. Its pair with
$F^\alpha_n$ occurs in the enumeration for $\eta$. Thus the search
succeeds, and injectivity forces every answer to be
$T(n,s^\alpha_n,F^\alpha_n)$. The enumeration at $\alpha$ now gives
both assertions. $\blacksquare$
