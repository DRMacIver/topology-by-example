---
name: 'Filled Julia sets that embed in the line'
status: lean
lean: TopologyByExample.embeddableInRealLine_filledJuliaSet_iff
order: 5
---
## Statement

$K_c$ embeds in $\mathbb R$ if and only if $c\notin M$ or $c=-2$.

## Proof

The [binary sequence space](shift.md) embeds by using ternary digits
$0,2$, and the [interval](interval.md) embeds directly.

Conversely, let $c\in M$. We give the argument for any nondegenerate
continuum $S$ with $f_c^{-1}(S)=S$, in particular for
[the connected filled set](connectedness.md). An embedding into the line
identifies $S$ with a compact interval. Negation acts on $S$ as a nonidentity
involution, so reverses order. Its unique fixed point $0$ is interior
in this interval. Each half, including $0$, maps homeomorphically onto
$S$ under $f_c$, since the fibres are precisely the pairs exchanged
by negation and the singleton at $0$. In particular $c=f_c(0)$ is an
endpoint. The opposite endpoint is $-c$, and it must be the image of
both endpoints. Thus $c^2+c=-c$, with $c\ne 0$, giving $c=-2$. $\blacksquare$
