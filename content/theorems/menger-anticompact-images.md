---
name: 'Sizes of images of anticompact strategically Menger spaces'
kind: general
concerns: {properties: [strategically-menger, regular, anticompact, countable-network, t2]}
status: lean
lean: TopologyByExample.MengerStability.image_size
---
## Statement

Let $X$ be regular, [anticompact](../properties/anticompact.md)
and [strategically Menger](../properties/strategically-menger.md).
For a continuous map $f:X\to Z$ into a Hausdorff space, $|f[X]|$
is at most the network weight of $Z$.

## Proof

By the [compact image cover](menger-compact-image-cover.md)
the image is covered by at most this many images of compact
sets. Each is finite and the network weight is taken to be
at least $\aleph_0$. $\blacksquare$
