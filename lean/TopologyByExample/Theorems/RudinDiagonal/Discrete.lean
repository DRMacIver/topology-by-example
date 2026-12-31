/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle002
import all TopologyByExample.Spaces.LeafBundle002
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Separation

/-!
# A discrete subspace of size continuum in Rudin's surfaces

Use lower requirements that enumerate a fixed dense set of rational
abscissae at different constant heights. Each selected chart then has
no irrational lower abscissa apart from its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Req RudinManifold.Panel TopologicalSpace
open scoped Cardinal

private def rational : Set I := Subtype.val ⁻¹' range (fun q : ℚ ↦ (q : ℝ))

private theorem dense_rational : Dense rational :=
  (show Dense (range (fun q : ℚ ↦ (q : ℝ))) from Rat.denseRange_cast).preimage
    isOpen_Ioo.isOpenEmbedding_subtypeVal.isOpenMap

private theorem rational_sequence :
    ∃ u : ℕ → I, DenseRange u ∧ ∀ n, u n ∈ rational := by
  have : Nonempty I := ⟨mid⟩
  have hc : rational.Countable := (countable_range _).preimage Subtype.val_injective
  obtain ⟨u, hu⟩ := hc.exists_eq_range dense_rational.nonempty
  exact ⟨u, (show Dense (range u) from hu ▸ dense_rational), fun n ↦ hu.symm ▸ mem_range_self n⟩

/-- A continuum of distinct centres whose chart dependencies use only
rational abscissae. No centre is rational. -/
private theorem marked :
    ∃ f : I → I, Injective f ∧ (∀ t, f t ∉ rational) ∧
      (∀ t b, Prior b (f t) → b ∈ rational) := by
  obtain ⟨u, hu, hq⟩ := rational_sequence
  let s (t : I) (n : ℕ) := (u n, t)
  have ht (t : I) : trace true (range (s t)) = univ := by
    refine eq_univ_of_forall fun x ↦ closure_minimal ?_ (trace_closed _ _) (hu x)
    rintro _ ⟨n, rfl⟩
    exact subset_closure (show axis (u n) ∈ place true '' range (s t) from
      ⟨s t n, mem_range_self _, rfl⟩)
  have hn : ¬ (univ : Set I).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ,
      Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum.not_ge
  let r (t : I) : Req :=
    ⟨(true, s t, s t), by simp, by simp only [ht, inter_self]; exact hn⟩
  refine ⟨fun t ↦ (r t).tag, fun a b h ↦ ?_, fun t h ↦ ?_, fun t b h ↦ ?_⟩
  · exact congrArg (fun v : Req ↦ (v.left 0).2) (tag_inj h)
  · exact (tag_spec (r t)).2.1 (Or.inl (Or.inr h))
  obtain ⟨v, hv, hb⟩ := h
  rw [tag_inj hv] at hb
  rcases hb with ⟨n, rfl⟩ | ⟨n, rfl⟩ <;> exact hq n

/-- A lower support away from the centre is inherited from an earlier chart. -/
def Inherited (C : I → Panel) : Prop :=
  ∀ a x, x ∈ supp (C a) → x ≠ a → ∃ b, Prior b a ∧ x ∈ supp (C b)

private theorem isolated {C : I → Panel} (hc : Inherited C) :
    ∃ f : I → I, Injective f ∧ ∀ t s, f s ∈ supp (C (f t)) → f s = f t := by
  obtain ⟨f, hi, hq, hp⟩ := marked
  refine ⟨f, hi, fun t s hs ↦ ?_⟩
  by_contra hn
  obtain ⟨b, hb, h⟩ := hc _ _ hs hn
  have hr := hp t b hb
  obtain ⟨_, ⟨r, rfl, _⟩, _⟩ := hc _ _ h (fun e ↦ hq s (e.symm ▸ hr))
  exact (tag_spec r).2.1 (Or.inl (Or.inr hr))

variable {X : Type} [TopologicalSpace X]

/-- Any of the atlases with Rudin's dependency condition admits a
discrete selection on exactly continuum many lower fibres. -/
theorem large_discrete {C : I → Panel} (hc : Inherited C) (p : I → X) (hp : Injective p)
    (ho : ∀ a, ∃ U, IsOpen U ∧ p a ∈ U ∧ ∀ x, p x ∈ U → x ∈ supp (C a)) :
    ∃ A : Set X, IsDiscrete A ∧ Cardinal.mk A = 𝔠 := by
  obtain ⟨f, hf, he⟩ := isolated hc
  refine ⟨range (p ∘ f), ?_, ?_⟩
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨t, rfl⟩
    obtain ⟨U, hu, ht, h⟩ := ho (f t)
    refine ⟨U, hu, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨ht, mem_range_self t⟩)⟩
    rintro _ ⟨hx, s, rfl⟩
    exact congrArg p (he t s (h _ hx))
  · rw [Cardinal.mk_range_eq _ (hp.comp hf), Cardinal.mk_Ioo_real zero_lt_one]

theorem no_spread (h : ∃ A : Set X, IsDiscrete A ∧ Cardinal.mk A = 𝔠) :
    ¬ CountableSpread X := by
  obtain ⟨A, hd, ha⟩ := h
  intro hs
  exact Cardinal.aleph0_lt_continuum.not_ge
    (ha.ge.trans (Cardinal.le_aleph0_iff_set_countable.mpr (hs.out A hd)))

theorem no_complete [SeparableSpace X]
    (h : ∃ A : Set X, IsDiscrete A ∧ Cardinal.mk A = 𝔠) : ¬ CompletelyNormalSpace X := by
  obtain ⟨A, hd, ha⟩ := h
  let : DiscreteTopology A := isDiscrete_iff_discreteTopology.mp hd
  exact not_completelyNormalSpace_of_continuum_le_mk ha.ge

/-- A marked point in a parametrisation forces a lower fibre in that chart. -/
theorem supports_mid {C : Panel} {x : I} (h : incl true (x, mid) ∈ range (run C)) :
    x ∈ supp C := by
  obtain ⟨⟨a, b⟩, he⟩ := h
  have ha : a = x := congrArg (fun u ↦ u.pos.1) he
  subst a
  exact congrArg Space.below he

end TopologyByExample.RudinDiagonal
