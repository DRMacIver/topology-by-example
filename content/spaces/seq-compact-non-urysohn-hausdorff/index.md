---
name: Sequentially compact non-Urysohn Hausdorff space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.seqCompactNonUrysohnHausdorff_not_urysohn)"}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: the sequentially compact non-Urysohn Hausdorff space
---
## Definition

Start with the product $\omega_1 \times (\mathbb{N} \cup \{\infty\})$ (where $\omega_1$ has the order topology and $\mathbb{N} \cup \{\infty\}$ is the one-point compactification of $\mathbb{N}$) and adjoin two poles $p_+$ and $p_-$. A basic open neighbourhood of $p_+$ consists of $p_+$ together with all points $(\alpha, 2k)$ with $\alpha > \beta$ for some $\beta < \omega_1$, while a basic open neighbourhood of $p_-$ consists of $p_-$ together with all points $(\alpha, 2k + 1)$ with $\alpha > \beta$.

## Description

This space is Hausdorff and sequentially compact (hence countably compact), yet the two poles $p_+$ and $p_-$ cannot be separated by disjoint closed neighbourhoods, so the space is not Urysohn.
