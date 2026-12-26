/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
public import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SymmetricSystems.Decide

/-!
# Fusion over a Souslin tree

Let `X` be a set with a countably closed order, let `W` be a Souslin tree, and let `H` be a relation
between `X` and `W` which passes to stronger elements in both coordinates. If each pair has a
stronger one in `H`, then below each element of `X` there is one which is related to densely many
nodes of `W`.

* `ClosedOrder`: a countably closed order in a transitive model; `ClosedOrder.prod`: products.
* `ClosedOrder.exists_fusion`: the theorem.
* `ClosedOrder.exists_iterate`: decreasing sequences given by a relation.
* `exists_node`: countably many requirements which are dense above a node of the tree hold at a
  common node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel TreePoset FarRelationRows
open TopologyByExample.Forcing (isOrdinal_omega)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X W I x x₀ t t₀ : ZFSet.{u}}
variable {L H : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem fst_in {p Y : ZFSet.{u}} (h : p ∈ ZFSet.prod X Y) : fst p ∈ X := by
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp h
  rwa [fst_pair]

private theorem snd_in {p Y : ZFSet.{u}} (h : p ∈ ZFSet.prod X Y) : snd p ∈ Y := by
  obtain ⟨x, -, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
  rwa [snd_pair]

/-- The relation `L` is a countably closed order of the set `X` in the model `V`; the relation
`L x y` means that `x` is stronger than `y`. -/
structure ClosedOrder (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (L : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The set belongs to the model. -/
  mem : X ∈ V
  /-- The order is definable. -/
  definable : Definable2 V L
  /-- The order is reflexive. -/
  refl : ∀ x ∈ X, L x x
  /-- The order is transitive. -/
  trans : ∀ x ∈ X, ∀ y ∈ X, ∀ w ∈ X, L x y → L y w → L x w
  /-- Decreasing sequences of countable length have lower bounds. -/
  lower : ∀ δ ∈ aleph1In V, (∃ v, v ∈ δ) → ∀ f ∈ V, ZFSet.IsFunc δ X f →
    (∀ w ∈ δ, ∀ v ∈ w, L (apply f w) (apply f v)) → ∃ x ∈ X, ∀ v ∈ δ, L x (apply f v)

namespace ClosedOrder

/-- The product of a countably closed order with itself. -/
theorem prod (S : ClosedOrder V X L) :
    ClosedOrder V (ZFSet.prod X X) fun p q ↦ L (fst p) (fst q) ∧ L (snd p) (snd q) where
  mem := prod_mem S.mem S.mem
  definable := .and (S.definable.app (defTerm_fst (.var 0)) (defTerm_fst (.var 1)))
    (S.definable.app (defTerm_snd (.var 0)) (defTerm_snd (.var 1)))
  refl := fun p hp ↦ ⟨S.refl _ (fst_in hp), S.refl _ (snd_in hp)⟩
  trans := fun p hp q hq r hr h h' ↦
    ⟨S.trans _ (fst_in hp) _ (fst_in hq) _ (fst_in hr) h.1 h'.1,
      S.trans _ (snd_in hp) _ (snd_in hq) _ (snd_in hr) h.2 h'.2⟩
  lower := fun δ hδ h0 f hf hff hd ↦ by
    have hδV := TransitiveModel.trans aleph1In_mem hδ
    have hδo := isOrdinal_aleph1In.mem hδ
    have hm {v} (hv : v ∈ δ) := apply_mem_codomain hff hv
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hδV S.mem
      (P := fun v y ↦ y = fst (apply f v)) (.eq' (.var 1) (defTerm_fst (defTerm_apply hf (.var 0))))
      fun v hv ↦ ⟨_, fst_in (hm hv), rfl⟩
    obtain ⟨g', hg', hgf', hgs'⟩ := exists_selector_of_definable hδV S.mem
      (P := fun v y ↦ y = snd (apply f v)) (.eq' (.var 1) (defTerm_snd (defTerm_apply hf (.var 0))))
      fun v hv ↦ ⟨_, snd_in (hm hv), rfl⟩
    obtain ⟨x, hx, hxg⟩ := S.lower δ hδ h0 g hg hgf fun w hw v hv ↦ by
      rw [hgs w hw, hgs v (hδo.isTransitive.mem_trans hv hw)]
      exact (hd w hw v hv).1
    obtain ⟨y, hy, hyg⟩ := S.lower δ hδ h0 g' hg' hgf' fun w hw v hv ↦ by
      rw [hgs' w hw, hgs' v (hδo.isTransitive.mem_trans hv hw)]
      exact (hd w hw v hv).2
    refine ⟨ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, fun v hv ↦ ?_⟩
    rw [fst_pair, snd_pair, ← hgs v hv, ← hgs' v hv]
    exact ⟨hxg v hv, hyg v hv⟩

/-- A sequence of elements in which each is related to the next, and its lower bound. -/
theorem exists_iterate (S : ClosedOrder V X L) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 V R) (hx₀ : x₀ ∈ X)
    (h : ∀ n ∈ ZFSet.omega, ∀ x ∈ X, L x x₀ → ∃ y ∈ X, L y x ∧ R n x y) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega X f ∧ apply f ∅ = x₀ ∧
      (∀ n ∈ ZFSet.omega, R n (apply f n) (apply f (insert n n))) ∧
      ∀ m n : ℕ, m ≤ n → L (apply f (zfNat n)) (apply f (zfNat m)) := by
  have hx₀V := TransitiveModel.trans S.mem hx₀
  let Y := ZFSet.sep (fun x ↦ L x x₀) X
  have hYd : Definable1 V fun x ↦ L x x₀ := S.definable.app (.var 0) (.const hx₀V)
  have hY : Y ∈ V := sep_mem_of_definable hYd S.mem
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hY
    (ZFSet.mem_sep.mpr ⟨hx₀, S.refl _ hx₀⟩) (R := fun n x y ↦ L y x ∧ R n x y)
    (.and (S.definable.app (.var 2) (.var 1)) hR) fun n hn x hx ↦ by
      obtain ⟨hx, hxx⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨y, hy, hyx, h⟩ := h n hn x hx hxx
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, S.trans _ hy _ hx _ hx₀ hyx hxx⟩, hyx, h⟩
  have hm (n : ℕ) : apply f (zfNat n) ∈ X :=
    ZFSet.sep_subset (apply_mem_codomain hff (zfNat_mem_omega n))
  refine ⟨f, hf, ⟨fun p hp ↦ ?_, hff.2⟩, hf0, fun n hn ↦ (hfs n hn).2, fun m n hmn ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
    have hy : y ∈ Y := hy
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.sep_subset hy⟩
  induction n, hmn using Nat.le_induction with
  | base => exact S.refl _ (hm m)
  | succ n _ ih => exact S.trans _ (hm _) _ (hm n) _ (hm m) (hfs _ (zfNat_mem_omega n)).1 ih

/-- A decreasing sequence of type `ω` has a lower bound. -/
theorem lower_omega (S : ClosedOrder V X L) {f : ZFSet.{u}} (hf : f ∈ V)
    (hff : ZFSet.IsFunc ZFSet.omega X f)
    (hd : ∀ m n : ℕ, m ≤ n → L (apply f (zfNat n)) (apply f (zfNat m))) :
    ∃ x ∈ X, ∀ n : ℕ, L x (apply f (zfNat n)) := by
  obtain ⟨x, hx, h⟩ := S.lower _ omega_mem_aleph1In ⟨∅, ZFSet.omega_zero⟩ f hf hff
    fun w hw v hv ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hw hv)
      exact hd m n (zfNat_mem_iff.mp hv).le
  exact ⟨x, hx, fun n ↦ h _ (zfNat_mem_omega n)⟩

/-- **Fusion over a Souslin tree.** A relation which passes to stronger elements and to longer
nodes, and which holds densely below `x₀` and above `t₀`, holds for one element below `x₀` with
densely many nodes above `t₀`. -/
theorem exists_fusion (S : ClosedOrder V X L) (hW : W ∈ V) (hWT : IsBinarySouslinTreeIn V W)
    (hH : Definable2 V H) (hHl : ∀ x ∈ X, ∀ y ∈ X, L y x → ∀ t ∈ W, H x t → H y t)
    (hHr : ∀ x ∈ X, ∀ s ∈ W, ∀ t ∈ W, s ⊆ t → H x s → H x t) (hx₀ : x₀ ∈ X) (ht₀ : t₀ ∈ W)
    (h : ∀ x ∈ X, L x x₀ → ∀ t ∈ W, t₀ ⊆ t → ∃ y ∈ X, L y x ∧ ∃ s ∈ W, t ⊆ s ∧ H y s) :
    ∃ x ∈ X, L x x₀ ∧ ∀ t ∈ W, t₀ ⊆ t → ∃ s ∈ W, t ⊆ s ∧ H x s := by
  by_contra! hno
  have hx₀V := TransitiveModel.trans S.mem hx₀
  have ht₀V := TransitiveModel.trans hW ht₀
  have h1 := aleph1In_mem (M := V)
  let J := ZFSet.sep (fun p ↦ L (fst p) x₀ ∧ H (fst p) (snd p)) (ZFSet.prod X W)
  have hJd : Definable1 V fun p ↦ L (fst p) x₀ ∧ H (fst p) (snd p) :=
    .and (S.definable.app (defTerm_fst (.var 0)) (.const hx₀V))
      (hH.app (defTerm_fst (.var 0)) (defTerm_snd (.var 0)))
  have hJ : J ∈ V := sep_mem_of_definable hJd (prod_mem S.mem hW)
  let Q (p q : ZFSet.{u}) := L (fst q) (fst p) ∧ ¬ snd p ⊆ snd q ∧ ¬ snd q ⊆ snd p
  have hQ : Definable2 V Q :=
    .and (S.definable.app (defTerm_fst (.var 1)) (defTerm_fst (.var 0)))
      (.and (.not (.subset' (defTerm_snd (.var 0)) (defTerm_snd (.var 1))))
        (.not (.subset' (defTerm_snd (.var 1)) (defTerm_snd (.var 0)))))
  let E := ZFSet.pairSep Q J J
  have hE : E ∈ V := pairSep_mem hQ hJ hJ
  have hEi {p q} : ZFSet.pair p q ∈ E ↔ p ∈ J ∧ q ∈ J ∧ Q p q := pair_mem_sep
  obtain ⟨g, hg, hgf, hgs⟩ := SymmetricSystems.exists_chain hJ hE fun α hα g hg hgf hgE ↦ by
    have hαV := TransitiveModel.trans h1 hα
    have hαo := isOrdinal_aleph1In.mem hα
    have hgm {v} (hv : v ∈ α) := ZFSet.mem_sep.mp (apply_mem_codomain hgf hv)
    -- a lower bound of the first coordinates
    obtain ⟨x, hx, hxx, hxg⟩ : ∃ x ∈ X, L x x₀ ∧ ∀ v ∈ α, L x (fst (apply g v)) := by
      by_cases h0 : ∃ v, v ∈ α
      · obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable hαV S.mem
          (P := fun v y ↦ y = fst (apply g v))
          (.eq' (.var 1) (defTerm_fst (defTerm_apply hg (.var 0))))
          fun v hv ↦ ⟨_, fst_in (hgm hv).1, rfl⟩
        obtain ⟨x, hx, hxc⟩ := S.lower α hα h0 c hc hcf fun w hw v hv ↦ by
          rw [hcs w hw, hcs v (hαo.isTransitive.mem_trans hv hw)]
          exact (hEi.mp (hgE w hw v hv)).2.2.1
        have hxg : ∀ v ∈ α, L x (fst (apply g v)) := fun v hv ↦ hcs v hv ▸ hxc v hv
        obtain ⟨v, hv⟩ := h0
        exact ⟨x, hx, S.trans _ hx _ (fst_in (hgm hv).1) _ hx₀ (hxg v hv) (hgm hv).2.1, hxg⟩
      · exact ⟨x₀, hx₀, S.refl _ hx₀, fun v hv ↦ (h0 ⟨v, hv⟩).elim⟩
    obtain ⟨t, ht, htt, htH⟩ := hno x hx hxx
    obtain ⟨y, hy, hyx, s, hs, hts, hys⟩ := h x hx hxx t ht htt
    have hyJ : ZFSet.pair y s ∈ J := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hs⟩, by
      rw [fst_pair, snd_pair]
      exact ⟨S.trans _ hy _ hx _ hx₀ hyx hxx, hys⟩⟩
    refine ⟨_, hyJ, fun v hv ↦ hEi.mpr ⟨apply_mem_codomain hgf hv, hyJ, ?_⟩⟩
    obtain ⟨hvm, -, hvH⟩ := hgm hv
    have hv1 := fst_in hvm
    have hv2 := snd_in hvm
    have hxv := hHl _ hv1 _ hx (hxg v hv) _ hv2 hvH
    simp only [Q, fst_pair, snd_pair]
    refine ⟨S.trans _ hy _ hx _ hv1 hyx (hxg v hv), fun hvs ↦ ?_, fun hsv ↦ ?_⟩
    · exact htH s hs hts (hHr x hx _ hv2 s hs hvs hxv)
    · exact htH _ hv2 (fun _ h ↦ hsv (hts h)) hxv
  -- the second coordinates form an uncountable antichain
  have hgm {v} (hv : v ∈ aleph1In V) := ZFSet.mem_sep.mp (apply_mem_codomain hgf hv)
  have ho := isOrdinal_aleph1In (M := V)
  have hinc {v w} (hv : v ∈ aleph1In V) (hw : w ∈ aleph1In V) (hvw : v ≠ w) :
      ¬ snd (apply g v) ⊆ snd (apply g w) := by
    rcases (ho.mem hv).mem_trichotomous (ho.mem hw) with h | h | h
    · exact (hEi.mp (hgs w hw v h)).2.2.2.1
    · exact (hvw h).elim
    · exact (hEi.mp (hgs v hv w h)).2.2.2.2
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable h1 hW
    (P := fun v y ↦ y = snd (apply g v)) (.eq' (.var 1) (defTerm_snd (defTerm_apply hg (.var 0))))
    fun v hv ↦ ⟨_, snd_in (hgm hv).1, rfl⟩
  have hcF := isFunction_of_isFunc hcf
  have hran {y} (hy : y ∈ ran c) : ∃ v ∈ aleph1In V, y = snd (apply g v) := by
    obtain ⟨v, hv⟩ := mem_ran.mp hy
    have hv' := (ZFSet.pair_mem_prod.mp (hcf.1 hv)).1
    exact ⟨v, hv', by rw [← hcs v hv', apply_eq_of_mem hcF hv]⟩
  refine not_isCountableIn_aleph1In (M := V) (hasInjectionIn_trans h1 (ran_mem hc) omega_mem
    ⟨c, hc, ⟨fun p hp ↦ ?_, hcf.2⟩, fun v hv w hw y _ hvy hwy ↦ ?_⟩
    (hWT.2.2.2.2.2 _ (ran_mem hc) (fun y hy ↦ ?_) fun y hy y' hy' hne hsub ↦ ?_))
  · obtain ⟨v, hv, y, -, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hv, mem_ran.mpr ⟨v, hp⟩⟩
  · by_contra hne
    apply hinc hv hw hne
    rw [← hcs v hv, ← hcs w hw, apply_eq_of_mem hcF hvy, apply_eq_of_mem hcF hwy]
  · obtain ⟨v, hv, rfl⟩ := hran hy
    exact snd_in (hgm hv).1
  · obtain ⟨v, hv, rfl⟩ := hran hy
    obtain ⟨w, hw, rfl⟩ := hran hy'
    exact hinc hv hw (fun h ↦ hne (h ▸ rfl)) hsub

end ClosedOrder

/-- Countably many requirements which are dense above a node of a Souslin tree and pass to longer
nodes hold at a common node. -/
theorem exists_node (hW : W ∈ V) (hWT : IsBinarySouslinTreeIn V W) (hI : I ∈ V)
    (hc : IsCountableIn V I) (hH : Definable2 V H)
    (hm : ∀ i ∈ I, ∀ y ∈ W, ∀ w ∈ W, y ⊆ w → H i y → H i w) (ht₀ : t₀ ∈ W)
    (hd : ∀ i ∈ I, ∀ x ∈ W, t₀ ⊆ x → ∃ y ∈ W, x ⊆ y ∧ H i y) :
    ∃ x ∈ W, t₀ ⊆ x ∧ ∀ i ∈ I, H i x := by
  have ht₀V := TransitiveModel.trans hW ht₀
  obtain ⟨x, hx, hxt, h⟩ := hWT.exists_common hW hI hc
    (P := fun i x ↦ (∀ w ∈ W, x ⊆ w → ¬ t₀ ⊆ w) ∨ H i x)
    (.or (.ball' (.const hW) (.imp (.subset' (.var 2) (.var 0))
      (.not (.subset' (.const ht₀V) (.var 0))))) hH)
    (fun i hi y hy w hw hyw h ↦ h.imp (fun h v hv hwv ↦ h v hv fun _ h ↦ hwv (hyw h))
      (hm i hi y hy w hw hyw))
    (fun i hi x hx ↦ by
      by_cases hx' : ∃ w ∈ W, x ⊆ w ∧ t₀ ⊆ w
      · obtain ⟨w, hw, hxw, htw⟩ := hx'
        obtain ⟨y, hy, hwy, h⟩ := hd i hi w hw htw
        exact ⟨y, hy, fun _ h ↦ hwy (hxw h), .inr h⟩
      · push Not at hx'
        exact ⟨x, hx, fun _ h ↦ h, .inl hx'⟩) ht₀
  exact ⟨x, hx, hxt, fun i hi ↦ (h i hi).resolve_left fun h ↦ h x hx (fun _ h ↦ h) hxt⟩

end TopologyByExample.FiniteChains
