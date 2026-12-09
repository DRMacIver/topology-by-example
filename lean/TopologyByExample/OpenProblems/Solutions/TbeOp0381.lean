/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Balogh
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.RudinStep

/-!
# A screenable normal space that is not collectionwise normal

Problem TBE-OP-0381 (Tall's Question E1 in *Open Problems in Topology*) asks for a screenable
normal `T₁` space, constructed without extra set-theoretic hypotheses, that is not collectionwise
normal. The answer is yes. Balogh constructed in ZFC a normal screenable space that is not
countably metacompact (a screenable Dowker space), and Rudin had shown that a normal screenable
non-paracompact space yields a normal screenable space that is not collectionwise normal.

We formalize Balogh's space (`TopologyByExample.ScreenableDowker.exists_screenable_dowker`) and
a form of Rudin's step that uses the Dowker property of Balogh's space
(`TopologyByExample.ScreenableDowker.exists_screenable_normal_not_cwn_of_dowker`): many copies
of the space, forming a discrete family of closed sets, are placed among isolated points whose
neighbourhoods are arranged so that normality and screenability survive while the copies cannot
be separated by disjoint open sets.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0381.proved`: the problem's statement.

## References and sources

* F. D. Tall, "Tall's problems", in *Open Problems in Topology* (J. van Mill and G. M. Reed,
  eds.), North-Holland (1990), Chapter 3, Question E1, p. 28 (the question).
* Z. Balogh, "A normal screenable nonparacompact space in ZFC", Proc. Amer. Math. Soc. 126
  (1998), 1835–1844 (the space).
* M. E. Rudin, "Collectionwise normality in screenable spaces", Proc. Amer. Math. Soc. 87
  (1983), 347–350 (the step to non-collectionwise normality).
* P. Nyikos, "A screenable, σ-relatively discrete Dowker space" and its expanded version "Some
  screenable, σ-relatively discrete Dowker spaces", manuscripts (2010) on the author's web page
  (an exposition of Balogh's construction and proof).

Tall's question and Nyikos's two manuscripts were read directly. Balogh's paper was not read: its
construction and proof are formalized from Nyikos's exposition, which keeps Balogh's numbering
and includes the two corrections to Balogh's paper noted there (J. Chaber's zbMATH review of
the paper was also consulted).
The main departures from the exposition: countable elementary submodels are replaced by explicit
countable closure sets (`TopologyByExample.ScreenableDowker.exists_countable_closed`); the
transfinite construction of Lemma 5.1 is replaced by an application of Zorn's lemma; traces of
family requests also restrict the index set, so that there are only `𝔠` control pairs.

Rudin's paper was not obtained (only its abstract, through zbMATH, was read), so the step to
non-collectionwise normality is not a transcription of her proof. Nyikos describes her technique
in one sentence (a discrete family of copies of the space immersed in a sea of isolated points);
from that description a construction was reconstructed with the help of an OpenAI Codex run, and
then checked, simplified and formalized here. It uses copies indexed by `Set (X × ℕ)` and, from
the input space, an increasing open cover `W n` such that open sets containing the complements
`(W n)ᶜ` always have a common point, rather than non-paracompactness alone.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0381

open TopologyByExample.ScreenableDowker

/-- **Balogh, with Rudin's reduction.** There is a screenable normal `T₁` space that is not
collectionwise normal. -/
theorem proved : SetTheoreticFlagship.TallScreenableNormalNonCwn := by
  obtain ⟨X, _, W, hN, hT, hscr, hWo, hWm, hWu, hD⟩ := exists_screenable_dowker
  obtain ⟨Z, _, hZ⟩ := exists_screenable_normal_not_cwn_of_dowker hscr W hWo hWm hWu hD
  exact ⟨Z, inferInstance, hZ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0381
