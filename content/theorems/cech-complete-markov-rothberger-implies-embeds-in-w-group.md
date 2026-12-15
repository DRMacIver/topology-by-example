---
name: A space that is Čech complete and Markov Rothberger embeds in a topological $W$-group
kind: implication
hypotheses:
- cech-complete
- markov-rothberger
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T876
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T876 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is Čech complete](../properties/cech-complete.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

$X$ [is Tychonoff](cech-complete-implies-tychonoff-space.md), [is completely regular](tychonoff-implies-completely-regular.md), and [is regular](completely-regular-implies-regular.md). It follows that $X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md), [is Rothberger](strategically-rothberger-implies-rothberger.md), and [is Menger](rothberger-implies-menger.md).

It follows that $X$ [is Lindelöf](menger-implies-lindelof.md), [is paracompact](regular-lindelof-implies-paracompact.md), and [is Hausdorff](tychonoff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is countable](t1-markov-rothberger-implies-countable.md), and [is sober](t2-implies-sober.md).

It follows that $X$ [is T₀](sober-implies-t0.md), [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md), and [is submetrizable](countable-functionally-hausdorff-implies-submetrizable.md). It follows that $X$ [is metrizable](cech-complete-paracompact-submetrizable-implies-metrizable.md) and [is pseudometrizable](metrizable-implies-pseudometrizable.md).

Thus $X$ [embeds in a topological $W$-group](pseudometrizable-implies-embeds-in-w-group.md). $\blacksquare$

## Examples

* [The long circle](../spaces/long-circle/index.md) is Čech complete and does not embed in a topological $W$-group.
* [The empty space](../spaces/empty-space/index.md) is Čech complete and is Markov Rothberger.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) does not embed in a topological $W$-group and is Markov Rothberger.
