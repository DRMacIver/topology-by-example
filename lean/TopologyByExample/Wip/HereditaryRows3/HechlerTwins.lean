/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Wip.HereditaryRows3.HechlerRank
import TopologyByExample.Forcing.IndependentSplitting.LaverPrikry
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A Hechler real which is generic over two models

Let `N` and `N'` be countable transitive models. Two Hechler conditions with the same finite
sequence, one in each model, have a common generic real: a real which is generic over both models
and belongs to both conditions. The two dense sets are met in turn. A dense set of one model is met
by an extension which also respects the current function of the other model.

* `exists_seq_of_tasks`: a decreasing sequence which completes countably many tasks.
* `Hechler.IsReal`: generic reals over a model.
* `Hechler.exists_common_real`: the common generic real.
* `Hechler.realSet`, `Hechler.IsReal.isGenericSet`: the generic filter on a copy of the poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If each state has a smaller state which completes a given task, then there is a decreasing
sequence of states which completes all tasks of a countable list. -/
theorem exists_seq_of_tasks {α τ : Type*} [Countable τ] [Nonempty τ] {Le : α → α → Prop}
    (hr : ∀ a, Le a a) (ht : ∀ a b c, Le a b → Le b c → Le a c) {P : τ → α → Prop}
    (h : ∀ t a, ∃ b, Le b a ∧ P t b) (a₀ : α) :
    ∃ s : ℕ → α, s 0 = a₀ ∧ (∀ m n, m ≤ n → Le (s n) (s m)) ∧ ∀ t, ∃ n, P t (s n) := by
  obtain ⟨f, hf⟩ := exists_surjective_nat τ
  choose nxt h1 h2 using h
  let s : ℕ → α := fun n ↦ Nat.rec a₀ (fun n a ↦ nxt (f n) a) n
  refine ⟨s, rfl, fun m n hmn ↦ ?_, fun t ↦ ?_⟩
  · induction n, hmn using Nat.le_induction with
    | base => exact hr _
    | succ n _ ih => exact ht _ _ _ (h1 (f n) (s n)) ih
  · obtain ⟨n, rfl⟩ := hf t
    exact ⟨n + 1, h2 (f n) (s n)⟩

namespace Hechler

/-- Any two finite sequences contained in `h` are contained in a third one. -/
@[expose] def IsBranch (h : ZFSet.{u}) : Prop :=
  ∀ s ∈ FS.{u}, ∀ t ∈ FS.{u}, s ⊆ h → t ⊆ h → ∃ r ∈ FS.{u}, r ⊆ h ∧ s ⊆ r ∧ t ⊆ r

/-- Fitting is transitive. -/
theorem Fits.trans {h s t : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}} (hh : IsBranch h)
    (hs : s ∈ FS.{u}) (hf : Fits h s f) (hg : Fits s t g)
    (hfg : ∀ u ∈ FS.{u}, g u ⊆ f u) : Fits h t g := by
  refine ⟨hg.1.trans hf.1, fun u hu k hk h1 h2 ↦ ?_⟩
  have hs' := snoc_mem_finSeqs hu hk
  obtain ⟨r, hr, -, h3, h4⟩ := hh s hs _ hs' hf.1 h2
  rcases finSeqs_prefix_linear hs hs' hr h3 h4 with h5 | h5
  · rcases (subset_snoc_iff hs hu hk).mp h5 with rfl | h5
    · exact hg.2 u hu k hk h1 fun _ h ↦ h
    · exact (hfg u hu).trans (hf.2 u hu k hk h5 h2)
  · exact hg.2 u hu k hk h1 h5

/-- The set `D` of conditions of the model `N` is dense. -/
@[expose] def IsDenseIn (N : Set ZFSet.{u}) [TransitiveModel N] (D : ZFSet.{u}) : Prop :=
  ∀ s ∈ FS.{u}, ∀ φ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ∃ t ∈ FS.{u},
    ∃ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ZFSet.pair t ψ ∈ D ∧ HLe t ψ s φ

/-- The real `h` is generic over the model `N`. -/
structure IsReal (N : Set ZFSet.{u}) [TransitiveModel N] (h : ZFSet.{u}) : Prop where
  branch : IsBranch h
  meets : ∀ D ∈ N, IsDenseIn N D → ∃ t ∈ FS.{u}, ∃ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u},
    ZFSet.pair t ψ ∈ D ∧ Fits h t (apply ψ)

/-- A state of the construction: a sequence with a function from each model. -/
private structure State (N N' : Set ZFSet.{u}) [TransitiveModel N] [TransitiveModel N'] where
  seq : ZFSet.{u}
  fst : ZFSet.{u}
  snd : ZFSet.{u}
  seq_mem : seq ∈ FS.{u}
  fst_mem : fst ∈ funsIn N FS.{u} ZFSet.omega.{u}
  snd_mem : snd ∈ funsIn N' FS.{u} ZFSet.omega.{u}

private theorem subset_of_mem_FS {t : ZFSet.{u}} (ht : t ∈ FS.{u}) :
    t ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := by
  obtain ⟨n, hn, h⟩ := mem_finSeqs.mp ht
  intro p hp
  obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hk, ha⟩

/-- **A common generic real.** Two conditions in two countable models which have the same finite
sequence contain a common real which is generic over both models. -/
theorem exists_common_real {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (hN : N.Countable) (hN' : N'.Countable) {s φ φ' : ZFSet.{u}} (hs : s ∈ FS.{u})
    (hφ : φ ∈ funsIn N FS.{u} ZFSet.omega.{u}) (hφ' : φ' ∈ funsIn N' FS.{u} ZFSet.omega.{u}) :
    ∃ h, IsReal N h ∧ IsReal N' h ∧ Fits h s (apply φ) ∧ Fits h s (apply φ') := by
  have := hN.to_subtype
  have := hN'.to_subtype
  have : Nonempty (N ⊕ N') := ⟨.inl ⟨∅, empty_mem N⟩⟩
  have hval {N : Set ZFSet.{u}} [TransitiveModel N] {φ : ZFSet.{u}}
      (h : φ ∈ funsIn N FS.{u} ZFSet.omega.{u}) (u : ZFSet.{u}) (hu : u ∈ FS.{u}) :
      apply φ u ∈ ZFSet.omega.{u} :=
    apply_mem_codomain ((mem_funsIn FS_mem omega_mem).mp h).2 hu
  let Le (p q : State N N') : Prop := HLe p.seq p.fst q.seq q.fst ∧ HLe p.seq p.snd q.seq q.snd
  let P (D : N ⊕ N') (p : State N N') : Prop := D.elim
    (fun D ↦ IsDenseIn N D.val → ZFSet.pair p.seq p.fst ∈ D.val)
    fun D ↦ IsDenseIn N' D.val → ZFSet.pair p.seq p.snd ∈ D.val
  obtain ⟨S, hS0, hSl, hSt⟩ := exists_seq_of_tasks (Le := Le) (P := P) (fun _ ↦ ⟨.refl, .refl⟩)
    (fun a b c h h' ↦ ⟨h.1.trans h'.1 a.seq_mem b.seq_mem, h.2.trans h'.2 a.seq_mem b.seq_mem⟩) (by
      rintro (D | D) ⟨t, ψ, ψ', ht, hψ, hψ'⟩
      · by_cases hd : IsDenseIn N D.val
        · obtain ⟨t₁, ht₁, ψ₁, hψ₁, h1, h2, h3⟩ :=
            exists_fitting D.property hd ht hψ (hval hψ')
          exact ⟨⟨t₁, ψ₁, ψ', ht₁, hψ₁, hψ'⟩, ⟨h2, hLe_iff.mpr ⟨h3, fun _ _ _ h ↦ h⟩⟩,
            fun _ ↦ h1⟩
        · exact ⟨_, ⟨.refl, .refl⟩, fun h ↦ (hd h).elim⟩
      · by_cases hd : IsDenseIn N' D.val
        · obtain ⟨t₁, ht₁, ψ₁, hψ₁, h1, h2, h3⟩ :=
            exists_fitting D.property hd ht hψ' (hval hψ)
          exact ⟨⟨t₁, ψ, ψ₁, ht₁, hψ, hψ₁⟩, ⟨hLe_iff.mpr ⟨h3, fun _ _ _ h ↦ h⟩, h2⟩,
            fun _ ↦ h1⟩
        · exact ⟨_, ⟨.refl, .refl⟩, fun h ↦ (hd h).elim⟩)
    ⟨s, φ, φ', hs, hφ, hφ'⟩
  let h := ZFSet.sep (fun x ↦ ∃ n, x ∈ (S n).seq) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hh (n : ℕ) : (S n).seq ⊆ h := fun x hx ↦
    ZFSet.mem_sep.mpr ⟨subset_of_mem_FS (S n).seq_mem hx, n, hx⟩
  have hfin {t : ZFSet.{u}} (ht : t ∈ FS.{u}) : t ⊆ h → ∃ n, t ⊆ (S n).seq := by
    refine IndependentSplitting.fs_induction (Q := fun t ↦ t ⊆ h → ∃ n, t ⊆ (S n).seq)
      (fun _ ↦ ⟨0, ZFSet.empty_subset _⟩) (fun r _ k _ ih hr ↦ ?_) ht
    obtain ⟨m, hm⟩ := ih ((subset_snoc _ _).trans hr)
    obtain ⟨-, n, hn⟩ := ZFSet.mem_sep.mp (hr (mem_snoc.mpr (.inl rfl)))
    refine ⟨max m n, fun x hx ↦ ?_⟩
    rcases mem_snoc.mp hx with rfl | hx
    · exact (hSl _ _ (le_max_right m n)).1.1 hn
    · exact (hSl _ _ (le_max_left m n)).1.1 (hm hx)
  have hb : IsBranch h := fun t ht t' ht' h1 h2 ↦ by
    obtain ⟨m, hm⟩ := hfin ht h1
    obtain ⟨n, hn⟩ := hfin ht' h2
    exact ⟨_, (S (max m n)).seq_mem, hh _, hm.trans (hSl _ _ (le_max_left m n)).1.1,
      hn.trans (hSl _ _ (le_max_right m n)).1.1⟩
  have hfit (n : ℕ) : Fits h (S n).seq (apply (S n).fst) ∧ Fits h (S n).seq (apply (S n).snd) := by
    refine ⟨⟨hh n, fun u hu k hk h1 h2 ↦ ?_⟩, ⟨hh n, fun u hu k hk h1 h2 ↦ ?_⟩⟩ <;>
      obtain ⟨m, hm⟩ := hfin (snoc_mem_finSeqs hu hk) h2
    · exact (hSl _ _ (le_max_left n m)).1.2.2 u hu k hk h1
        (hm.trans (hSl _ _ (le_max_right n m)).1.1)
    · exact (hSl _ _ (le_max_left n m)).2.2.2 u hu k hk h1
        (hm.trans (hSl _ _ (le_max_right n m)).1.1)
  refine ⟨h, ⟨hb, fun D hD hd ↦ ?_⟩, ⟨hb, fun D hD hd ↦ ?_⟩, ?_⟩
  · obtain ⟨n, hn⟩ := hSt (.inl ⟨D, hD⟩)
    exact ⟨_, (S n).seq_mem, _, (S n).fst_mem, hn hd, (hfit n).1⟩
  · obtain ⟨n, hn⟩ := hSt (.inr ⟨D, hD⟩)
    exact ⟨_, (S n).seq_mem, _, (S n).snd_mem, hn hd, (hfit n).2⟩
  · have := hfit 0
    rwa [hS0] at this

/-- Two functions have a pointwise maximum in the model. -/
private theorem exists_max {N : Set ZFSet.{u}} [TransitiveModel N] {φ ψ : ZFSet.{u}}
    (hφ : φ ∈ funsIn N FS.{u} ZFSet.omega.{u}) (hψ : ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}) :
    ∃ χ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ∀ u ∈ FS.{u}, apply φ u ⊆ apply χ u ∧
      apply ψ u ⊆ apply χ u ∧ (apply χ u = apply φ u ∨ apply χ u = apply ψ u) := by
  have hF : FS.{u} ∈ N := FS_mem
  have hw := omega_mem (M := N)
  obtain ⟨hφN, hφf⟩ := (mem_funsIn hF hw).mp hφ
  obtain ⟨hψN, hψf⟩ := (mem_funsIn hF hw).mp hψ
  have hv {f : ZFSet.{u}} (hf : ZFSet.IsFunc FS.{u} ZFSet.omega.{u} f) {u : ZFSet.{u}}
      (hu : u ∈ FS.{u}) : ZFSet.pair u (apply f u) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hu)
  obtain ⟨χ, hχ, hχf, h⟩ := exists_selector_of_definable hF hw (P := fun u c ↦
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair u i ∈ φ ∧ ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair u j ∈ ψ ∧
      i ⊆ c ∧ j ⊆ c ∧ (c = i ∨ c = j)) (by zfdef) fun u hu ↦ by
        have h1 := apply_mem_codomain hφf hu
        have h2 := apply_mem_codomain hψf hu
        rcases (isOrdinal_omega.mem h1).subset_total (isOrdinal_omega.mem h2) with h | h
        · exact ⟨_, h2, _, h1, hv hφf hu, _, h2, hv hψf hu, h, fun _ h ↦ h, .inr rfl⟩
        · exact ⟨_, h1, _, h1, hv hφf hu, _, h2, hv hψf hu, fun _ h ↦ h, h, .inl rfl⟩
  refine ⟨χ, (mem_funsIn hF hw).mpr ⟨hχ, hχf⟩, fun u hu ↦ ?_⟩
  obtain ⟨i, -, hi, j, -, hj, h⟩ := h u hu
  rwa [apply_eq_of_mem (isFunction_of_isFunc hφf) hi,
    apply_eq_of_mem (isFunction_of_isFunc hψf) hj]

/-- The conditions which contain the real `h`, for a copy of the poset. -/
@[expose] noncomputable def realSet (N : Set ZFSet.{u}) [TransitiveModel N] (O e h : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun ζ ↦ ∃ t ∈ FS.{u}, ∃ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u},
    ZFSet.pair ζ (ZFSet.pair t ψ) ∈ e ∧ Fits h t (apply ψ)) O

/-- The conditions which contain a generic real form a generic filter. -/
theorem IsReal.isGenericSet {N : Set ZFSet.{u}} [TransitiveModel N] {R O e h : ZFSet.{u}}
    (hh : IsReal N h) (hc : IsCopy N R O e) (hO : O ∈ N) (h0 : ∅ ∈ O) (hR : R ⊆ ZFSet.prod O O)
    (he : e ∈ N) : IsGenericSet N O R (realSet N O e h) := by
  have hF : FS.{u} ∈ N := FS_mem
  have hG : funsIn N FS.{u} ZFSet.omega.{u} ∈ N := funsIn_mem hF omega_mem
  refine ⟨ZFSet.sep_subset, ?_, fun ξ hξ η hξη ↦ ?_, fun ξ hξ η hη ↦ ?_, fun D hD hd ↦ ?_⟩
  · obtain ⟨φ, hφ, hz, h1⟩ := hc.zero
    exact ZFSet.mem_sep.mpr ⟨h0, ∅, empty_mem_finSeqs_omega, φ, hφ, h1, ZFSet.empty_subset _,
      fun u hu k _ _ _ ↦ hz u hu ▸ ZFSet.empty_subset _⟩
  · obtain ⟨hξO, t, ht, ψ, hψ, h1, h2⟩ := ZFSet.mem_sep.mp hξ
    have hηO := (ZFSet.pair_mem_prod.mp (hR hξη)).2
    obtain ⟨s, hs, φ, hφ, h3⟩ := hc.total η hηO
    obtain ⟨h4, h5⟩ := hLe_iff.mp ((hc.le_iff ξ hξO η hηO t ht s hs ψ hψ φ hφ h1 h3).mp hξη)
    exact ZFSet.mem_sep.mpr ⟨hηO, s, hs, φ, hφ, h3, h2.trans hh.branch ht h4 h5⟩
  · obtain ⟨hξO, t, ht, ψ, hψ, h1, h2⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨hηO, s, hs, φ, hφ, h3, h4⟩ := ZFSet.mem_sep.mp hη
    obtain ⟨r, hr, hrh, htr, hsr⟩ := hh.branch t ht s hs h2.1 h4.1
    obtain ⟨χ, hχ, hle⟩ := exists_max hψ hφ
    obtain ⟨ζ, hζ, h5⟩ := hc.surj r hr χ hχ
    have h6 : Fits r t (apply ψ) := ⟨htr, fun u hu k hk h6 h7 ↦ h2.2 u hu k hk h6 (h7.trans hrh)⟩
    have h7 : Fits r s (apply φ) := ⟨hsr, fun u hu k hk h6 h7 ↦ h4.2 u hu k hk h6 (h7.trans hrh)⟩
    refine ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, r, hr, χ, hχ, h5, hrh, fun u hu k hk h8 h9 ↦ ?_⟩,
      (hc.le_iff ζ hζ ξ hξO r hr t ht χ hχ ψ hψ h5 h1).mpr
        (hLe_iff.mpr ⟨h6, fun u hu ↦ (hle u hu).1⟩),
      (hc.le_iff ζ hζ η hηO r hr s hs χ hχ φ hφ h5 h3).mpr
        (hLe_iff.mpr ⟨h7, fun u hu ↦ (hle u hu).2.1⟩)⟩
    rcases (hle u hu).2.2 with h | h
    · exact h ▸ h2.2 u hu k hk (htr.trans h8) h9
    · exact h ▸ h4.2 u hu k hk (hsr.trans h8) h9
  · let D' := ZFSet.sep (fun p ↦ ∃ ζ ∈ D, ζ ∈ O ∧ ZFSet.pair ζ p ∈ e)
      (ZFSet.prod FS (funsIn N FS.{u} ZFSet.omega.{u}))
    have hD' : D' ∈ N := by
      refine sep_mem_of_definable ?_ (prod_mem hF hG)
      zfdef
    obtain ⟨t, ht, ψ, hψ, h1, h2⟩ := hh.meets D' hD' fun s hs φ hφ ↦ by
      obtain ⟨ξ, hξ, h1⟩ := hc.surj s hs φ hφ
      obtain ⟨η, hη, h2⟩ := hd ξ hξ
      have hηO := (ZFSet.pair_mem_prod.mp (hR h2)).1
      obtain ⟨t, ht, ψ, hψ, h3⟩ := hc.total η hηO
      exact ⟨t, ht, ψ, hψ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hψ⟩, η, hη, hηO, h3⟩,
        (hc.le_iff η hηO ξ hξ t ht s hs ψ hψ φ hφ h3 h1).mp h2⟩
    obtain ⟨-, ζ, hζ, hζO, h3⟩ := ZFSet.mem_sep.mp h1
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζO, t, ht, ψ, hψ, h3, h2⟩, hζ⟩

end Hechler

end TopologyByExample.Forcing
