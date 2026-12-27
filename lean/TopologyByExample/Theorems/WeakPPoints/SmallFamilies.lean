/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.PairConstraints
public import TopologyByExample.Theorems.WeakPPoints.Avoidance

/-!
# Avoiding families of at most κ other uniform ultrafilters

Suppose every smaller family can already be avoided. For a family of
size θ, each of its members can see at most θ of the θ⁺ new neighborhoods,
because all the pair colours in that fiber are bounded. One neighborhood
therefore misses the entire family. This argument also applies to singular θ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

variable {κ θ : Cardinal.{0}} {X : Type} {p : Uniform X κ}

theorem PairConstraints.step (hp : PairConstraints p) (hθ : ℵ₀ ≤ θ) (ht : θ ≤ κ)
    {S : Set (Uniform X κ)} (hs : #S ≤ θ) (hn : p ∉ S)
    (ih : ∀ T : Set (Uniform X κ), #T < θ → p ∉ T → Avoids p T) : Avoids p S := by
  obtain ⟨j⟩ := index_embedding hs
  let e := j.trans (initial ht).toEmbedding
  have hi (q : S) : #(Iio (e q)) < θ :=
    (mk_initial_image ht (j q)).trans_lt (mk_initial (j q))
  obtain ⟨B, hb, he⟩ := smaller_tests hθ hn e ih
  obtain ⟨D, hd, hpair⟩ := hp B hb
  let u := initial (succ_le_succ ht)
  let F (q : S) := {a : Label θ | D (u a) ∈ q.val.val}
  have hf (q : S) : #(F q) ≤ θ := by
    apply bounded_colors ht (F q) (e q) (hi q)
    intro a ha b hb hab
    have hmem : D (u a) ∩ D (u b) ∈ q.val.val :=
      inter_mem (f := (q.val.val : Filter X)) ha hb
    have hv := mem_of_almost (p := q.val) hmem (hpair _ _ (u.strictMono hab))
    exact not_le.mp fun hle ↦ he _ (color_bound ht b _) q hle hv
  obtain ⟨a, ha⟩ := uncovered hθ hs F hf
  exact ⟨D (u a), hd _, fun q hq ↦ ha ⟨q, hq⟩⟩

/-- One basic clopen set separates the point from a family of size at most κ. -/
theorem PairConstraints.avoids (hp : PairConstraints p) (S : Set (Uniform X κ))
    (hs : #S ≤ κ) (hn : p ∉ S) : Avoids p S := by
  suffices h : ∀ θ : Cardinal.{0}, θ ≤ κ → ∀ T : Set (Uniform X κ),
      #T ≤ θ → p ∉ T → Avoids p T from h _ hs S le_rfl hn
  intro θ
  have hw : WellFounded ((· < ·) : Cardinal.{0} → Cardinal.{0} → Prop) := wellFounded_lt
  induction θ using hw.induction with
  | h θ ih =>
    intro ht T hT hn
    rcases lt_or_ge θ ℵ₀ with h | h
    · exact avoids_finite (lt_aleph0_iff_set_finite.mp (hT.trans_lt h)) hn
    · exact hp.step h ht hT hn fun U hu ↦ ih _ hu (hu.le.trans ht) U le_rfl

end TopologyByExample.WeakPPoints
