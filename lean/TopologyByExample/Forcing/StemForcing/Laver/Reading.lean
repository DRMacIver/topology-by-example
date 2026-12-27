/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Basic
import TopologyByExample.Forcing.Proper.LaverPureFusion
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading a sequence of names along the successors of the stem of a Laver tree

Let `Φ j i` be properties of Laver trees which pass to smaller trees and hold for a tree if they
hold densely below it. For each `j`, suppose that finitely many of the properties `Φ j i` suffice
below each condition. Then each Laver tree has a pure extension such that, for each `j`, one
property `Φ j i` holds for the subtrees at almost all immediate successors of the stem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T U V s t : ZFSet.{u}}
  {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The tree `X` is a condition of Laver forcing with the stem `t`. -/
def LaverStem (M : Set ZFSet.{u}) [TransitiveModel M] (X t : ZFSet.{u}) : Prop :=
  X ∈ laverP M ∧ IsLaverStem X t

/-- Pure decision for one index. -/
theorem Decidable.laver_pure (h : Decidable (laverPoset M) T Φ) (hU : (laverPoset M).Le U T)
    (hs : IsLaverStem U s) {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) :
    ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V s ∧ ∃ i ∈ ZFSet.omega, Φ j i V := by
  obtain ⟨n, hn⟩ := h.finite j hj
  have hjM : j ∈ M := trans omega_mem hj
  have hd := h.definable
  obtain ⟨V, h1, h2, i, h3⟩ := laver_pure_alternative (laverPoset_le_iff.mp hU).1 hs
    (ι := Fin n) (fun i ↦ Φ j (zfNat i)) (fun i ↦ by
      have hi := trans (M := M) omega_mem (zfNat_mem_omega i.val)
      zfdef [hd]) (fun i ↦ h.mono j _) (fun i ↦ h.closed j _) fun q hq ↦ by
      obtain ⟨r, hr, i, hi, h⟩ := hn q (hq.trans hU)
      exact ⟨r, hr, ⟨i, hi⟩, h⟩
  exact ⟨V, h1, h2, _, zfNat_mem_omega _, h3⟩

private theorem snoc_eq_of_subset {k l w : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega)
    (hw : w ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (h1 : snoc t k ⊆ w) (h2 : snoc t l ⊆ w) : snoc t k = snoc t l := by
  have h3 := snoc_mem_finSeqs ht hk
  have h4 := snoc_mem_finSeqs ht hl
  have hd : dom (snoc t k) = dom (snoc t l) := by rw [dom_snoc ht hk, dom_snoc ht hl]
  rcases finSeqs_prefix_linear h3 h4 hw h1 h2 with h | h
  · exact finSeqs_eq_of_subset_dom_eq h3 h4 h hd
  · exact (finSeqs_eq_of_subset_dom_eq h4 h3 h hd.symm).symm

/-- A decreasing sequence `f` of pure extensions of `U`, with stem `t`, and an increasing sequence
`g` such that `g n` is the last term of a successor of `t` in `f n` for `n > 0`. -/
private structure Diag (U t f g : ZFSet.{u}) (G : ℕ → ℕ) : Prop where
  mem : f ∈ M ∧ g ∈ M
  funs : ZFSet.IsFunc ZFSet.omega (laverP M) f ∧ ZFSet.IsFunc ZFSet.omega ZFSet.omega g
  tree : ∀ n : ℕ, (laverPoset M).Le (apply f (zfNat n)) U ∧ IsLaverStem (apply f (zfNat n)) t
  value : ∀ n : ℕ, apply g (zfNat n) = zfNat (G n)
  strict : StrictMono G
  succ : ∀ n : ℕ, snoc t (zfNat (G (n + 1))) ∈ apply f (zfNat (n + 1))

private theorem exists_diag (h : Decidable (laverPoset M) T Φ) (hU : (laverPoset M).Le U T)
    (ht : IsLaverStem U t) : ∃ f g G, Diag (M := M) U t f g G ∧
      (∀ m n : ℕ, m ≤ n → (laverPoset M).Le (apply f (zfNat n)) (apply f (zfNat m))) ∧
      ∀ n : ℕ, ∃ i ∈ ZFSet.omega, Φ (zfNat n) i (apply f (zfNat (n + 1))) := by
  have hω := omega_mem (M := M)
  have hP := laverP_mem (M := M)
  obtain ⟨hUt, hTt, -⟩ := laverPoset_le_iff.mp hU
  have htM := trans hUt.1 ht.1
  have hd := h.definable
  have hle := definable_le (laverPoset M)
  have hls := definable2_laver_le_stem hUt
  have hsn {i : ℕ} : DefTerm M (fun ρ ↦ snoc t (ρ i)) := .snoc (.const htM) (.var i)
  let A := ZFSet.sep (fun X ↦ (laverPoset M).Le X U ∧ IsLaverStem X t) (laverP M)
  have hA : A ∈ M := sep_mem_of_definable (by
    have : Definable1 M fun X ↦ (laverPoset M).Le X U ∧ IsLaverStem X t := by
      exact hls.app (.const htM) (.var 0)
    exact this) hP
  have hUA : U ∈ A := ZFSet.mem_sep.mpr ⟨hU.mem_left, .refl hU.mem_left, ht⟩
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hA hUA
    (R := fun j x y ↦ (laverPoset M).Le y x ∧ ∃ i ∈ ZFSet.omega, Φ j i y) (by zfdef [hle, hd])
    fun j hj x hx ↦ by
      obtain ⟨-, h1, h2⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨V, h3, h4, h5⟩ := h.laver_pure (h1.trans hU) h2 hj
      exact ⟨V, ZFSet.mem_sep.mpr ⟨h3.mem_left, h3.trans h1, h4⟩, h3, h5⟩
  have hfA (n : ℕ) : (laverPoset M).Le (apply f (zfNat n)) U ∧ IsLaverStem (apply f (zfNat n)) t :=
    (ZFSet.mem_sep.mp (apply_mem_codomain hff (zfNat_mem_omega n))).2
  have hfm (m n : ℕ) (hmn : m ≤ n) :
      (laverPoset M).Le (apply f (zfNat n)) (apply f (zfNat m)) := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl (hfA m).1.mem_left
    | succ n _ ih => exact (hfs _ (zfNat_mem_omega n)).1.trans ih
  have hfp (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  obtain ⟨g, hg, hgf, -, hgs⟩ := exists_sequence_of_definable hω ZFSet.omega_zero
    (R := fun j x y ↦ x ∈ y ∧ ∃ X ∈ laverP M, ZFSet.pair (insert j j) X ∈ f ∧ snoc t y ∈ X)
    (by zfdef [hsn]) fun j hj x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨k, hk, hxk, hkf⟩ := (hfA (n + 1)).2.2.2 t (hfA (n + 1)).2.1 (fun _ h ↦ h) x hx
      exact ⟨k, hk, hxk, _, (hfA (n + 1)).1.mem_left, hfp (n + 1), hkf⟩
  have hG (n : ℕ) : ∃ m : ℕ, apply g (zfNat n) = zfNat m :=
    mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega n))
  choose G hG using hG
  refine ⟨f, g, G, ⟨⟨hf, hg⟩, ⟨⟨fun z hz ↦ ?_, hff.2⟩, hgf⟩, hfA, hG,
    strictMono_nat_of_lt_succ fun n ↦ ?_, fun n ↦ ?_⟩, hfm, fun n ↦ (hfs _ (zfNat_mem_omega n)).2⟩
  · obtain ⟨j, hj, X, hX, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.mem_sep.mp hX).1⟩
  · have := (hgs _ (zfNat_mem_omega n)).1
    rw [hG, show insert (zfNat n) (zfNat n) = (zfNat (n + 1) : ZFSet.{u}) from rfl, hG] at this
    exact zfNat_mem_iff.mp this
  · obtain ⟨-, X, -, h1, h2⟩ := hgs _ (zfNat_mem_omega n)
    rw [show insert (zfNat n) (zfNat n) = (zfNat (n + 1) : ZFSet.{u}) from rfl] at h1 h2
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) h1]
    rwa [hG] at h2

/-- The union of the trees `f n` above the successors given by `g`. -/
private theorem Diag.join {f g : ZFSet.{u}} {G : ℕ → ℕ} (h : Diag (M := M) U t f g G)
    (hUt : IsLaverTree M U) (ht : IsLaverStem U t) :
    ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ ∀ k ∈ ZFSet.omega, ∀ X,
      (laverPoset M).Le X V → IsLaverStem X (snoc t k) →
        ∃ n, k = zfNat (G n) ∧ (laverPoset M).Le X (apply f (zfNat n)) := by
  obtain ⟨⟨hf, hg⟩, ⟨hff, hgf⟩, hfA, hG, hGm, hGt⟩ := h
  have hω := omega_mem (M := M)
  have hP := laverP_mem (M := M)
  have hts := hUt.2.1 ht.1
  have htM := trans hUt.1 ht.1
  have hle := definable_le (laverPoset M)
  have hls := definable2_laver_le_stem hUt
  have hsn {i : ℕ} : DefTerm M (fun ρ ↦ snoc t (ρ i)) := .snoc (.const htM) (.var i)
  let J (u X : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ZFSet.pair j k ∈ g ∧
    u = snoc t k ∧ ∃ Y ∈ laverP M, ZFSet.pair j Y ∈ f ∧ (laverPoset M).Le X Y ∧
      ((laverPoset M).Le X U ∧ IsLaverStem X u)
  have hJ : Definable2 M J := by
    have hls' : Definable2 M fun X u ↦ (laverPoset M).Le X U ∧ IsLaverStem X u :=
      hls.app (.var 1) (.var 0)
    have : J = fun u X ↦ ∃ j ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ZFSet.pair j k ∈ g ∧
      u = snoc t k ∧ ∃ Y ∈ laverP M, ZFSet.pair j Y ∈ f ∧ (laverPoset M).Le X Y ∧
        (fun X u ↦ (laverPoset M).Le X U ∧ IsLaverStem X u) X u := rfl
    rw [this]
    generalize (fun X u ↦ (laverPoset M).Le X U ∧ IsLaverStem X u) = Q at hls'
    zfdef [hsn, hle, hls']
  let I := ZFSet.sep (fun u ↦ ∃ X ∈ laverP M, J u X) U
  have hI : I ∈ M := by
    have hU := hUt.1
    clear_value J
    exact sep_mem_of_definable (by zfdef [hJ]) hU
  obtain ⟨F, hF, hFf, hFJ⟩ := exists_selector_of_definable hI hP hJ
    fun u hu ↦ (ZFSet.mem_sep.mp hu).2
  have hJn {u X} (hu : J u X) : ∃ n, u = snoc t (zfNat (G n)) ∧
      (laverPoset M).Le X (apply f (zfNat n)) ∧ (laverPoset M).Le X U ∧ IsLaverStem X u := by
    obtain ⟨j, hj, k, -, h1, h2, Y, -, h3, h4, h5⟩ := hu
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    have h6 := apply_eq_of_mem (isFunction_of_isFunc hgf) h1
    have h7 := apply_eq_of_mem (isFunction_of_isFunc hff) h3
    rw [hG] at h6
    exact ⟨n, h6 ▸ h2, h7 ▸ h4, h5⟩
  have hIn (n : ℕ) : snoc t (zfNat (G (n + 1))) ∈ I := by
    obtain ⟨h1, h2⟩ := hfA (n + 1)
    obtain ⟨h3, h4⟩ := isLaverTree_laverSubtree (laverPoset_le_iff.mp h1).1 h2 (hGt n)
      (subset_snoc _ _)
    have h5 : (laverPoset M).Le (laverSubtree (apply f (zfNat (n + 1)))
        (snoc t (zfNat (G (n + 1))))) (apply f (zfNat (n + 1))) :=
      laverPoset_le_iff.mpr ⟨h3, (laverPoset_le_iff.mp h1).1, laverSubtree_subset _ _⟩
    exact ZFSet.mem_sep.mpr ⟨(laverPoset_le_iff.mp h1).2.2 (hGt n), _, h5.mem_left, _,
      zfNat_mem_omega (n + 1), _, zfNat_mem_omega (G (n + 1)),
      hG (n + 1) ▸ pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega (n + 1)), rfl, _, h1.mem_left,
      pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega (n + 1)), h5, h5.trans h1, h4⟩
  obtain ⟨h1, h2, -⟩ := laver_join_succ hUt ht.1 (I := I) (F := F)
    (fun u hu ↦ by
      obtain ⟨n, h1, -⟩ := hJn (hFJ u hu)
      exact ⟨_, zfNat_mem_omega _, h1⟩)
    (fun N hN ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hN
      exact ⟨_, zfNat_mem_omega (G (n + 1)), zfNat_mem_iff.mpr
        ((Nat.lt_succ_self n).trans_le (hGm.le_apply)), hIn n⟩) hF hFf
    fun u hu ↦ by
      obtain ⟨n, -, -, h1, h2⟩ := hJn (hFJ u hu)
      exact ⟨h1, h2⟩
  refine ⟨_, h1, h2, fun k hk X hX hXs ↦ ?_⟩
  obtain ⟨hXt, -, hXS⟩ := laverPoset_le_iff.mp hX
  have hks := snoc_mem_finSeqs hts hk
  have hcov {w} (hw : w ∈ X) : ∃ u ∈ I, w ∈ apply F u ∧ IsLaverStem (apply F u) u ∧
      ∃ n, u = snoc t (zfNat (G n)) ∧ (laverPoset M).Le (apply F u) (apply f (zfNat n)) := by
    obtain ⟨Y, hY, hwY⟩ := ZFSet.mem_sUnion.mp (hXS hw)
    obtain ⟨u, hu⟩ := mem_ran.mp hY
    have huI := (ZFSet.pair_mem_prod.mp (hFf.1 hu)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hFf) hu] at hwY
    obtain ⟨n, h4, h5, -, h6⟩ := hJn (hFJ u huI)
    exact ⟨u, huI, hwY, h6, n, h4, h5⟩
  have hsame {u w} (hun : ∃ n, u = snoc t (zfNat (G n))) (hwu : w ∈ apply F u)
      (hst : IsLaverStem (apply F u) u) (hF : IsLaverTree M (apply F u))
      (hkw : snoc t k ⊆ w) : u = snoc t k := by
    obtain ⟨n, rfl⟩ := hun
    rcases hst.2.1 w hwu with h4 | h4
    · exact snoc_eq_of_subset hts (hF.2.1 hst.1) (zfNat_mem_omega _) hk (fun _ h ↦ h)
        fun _ h ↦ h4 (hkw h)
    · exact snoc_eq_of_subset hts (hF.2.1 hwu) (zfNat_mem_omega _) hk h4 hkw
  obtain ⟨u, hu, hwu, hst, n, hun, hle⟩ := hcov hXs.1
  have huk := hsame ⟨n, hun⟩ hwu hst (laverPoset_le_iff.mp hle).1 fun _ h ↦ h
  have hkn : k = zfNat (G n) :=
    snoc_index_eq_of_subset hks (fun _ h ↦ h) (hun ▸ huk ▸ fun _ h ↦ h)
  have hsub : X ⊆ apply F u := fun w hw ↦ by
    rcases hXs.2.1 w hw with h4 | h4
    · exact (laverPoset_le_iff.mp hle).1.prefix_mem hwu (hXt.2.1 hw) h4
    · obtain ⟨u', hu', hwu', hst', n', hun', hle'⟩ := hcov hw
      have h5 := hsame ⟨n', hun'⟩ hwu' hst' (laverPoset_le_iff.mp hle').1 h4
      rwa [huk, ← h5]
  exact ⟨n, hkn, (laverPoset_le_iff.mpr ⟨hXt, (laverPoset_le_iff.mp hle).1, hsub⟩).trans hle⟩

/-- **Reading at the stem.** -/
theorem Decidable.laver_reads (h : Decidable (laverPoset M) T Φ) (hU : (laverPoset M).Le U T)
    (ht : LaverStem M U t) : ∃ V, (laverPoset M).Le V U ∧ LaverStem M V t ∧
      ReadsAt (laverPoset M) (LaverStem M) Φ V t := by
  obtain ⟨f, g, G, hD, hfm, hfi⟩ := exists_diag h hU ht.2
  obtain ⟨V, h1, h2, h3⟩ := hD.join (laverPoset_le_iff.mp hU).1 ht.2
  refine ⟨V, h1, ⟨h1.mem_left, h2⟩, fun j hj ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨i, hi, h4⟩ := hfi m
  refine ⟨i, hi, _, zfNat_mem_omega (G m), fun k hk hmk X hX hXs ↦ h.mono _ _ _ _ ?_ h4⟩
  obtain ⟨n, rfl, hle⟩ := h3 k hk X hX hXs.2
  exact hle.trans (hfm _ _ (hD.strict.lt_iff_lt.mp (zfNat_mem_iff.mp hmk)))

end TopologyByExample.Forcing.RandomKept.Stem
