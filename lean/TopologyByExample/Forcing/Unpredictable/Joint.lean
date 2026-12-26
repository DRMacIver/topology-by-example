/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.ProperModels.TreeIterand
public import TopologyByExample.Forcing.Unpredictable.Principle
public import TopologyByExample.Forcing.Unpredictable.Swap
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# The unpredictability principle in models of Souslin's hypothesis

Let an iterand depend only on the model over which it is taken, and let it have a uniformly
definable automorphism of order two which moves a condition of the ground model to an incompatible
one. Then the unpredictability principle holds after the countable support iteration of length `ω₂`
which alternates this iterand with the poset destroying Souslin trees.

Cohen forcing is such an iterand: change the first value of each finite binary sequence. So the
unpredictability principle holds in the corresponding model of Souslin's hypothesis, together with
the profile of this model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- The iterand is determined by the model over which it is taken. -/
@[expose] def IsDetermined (A : CSIterSpec M κ) : Prop :=
  ∃ a b : Set ZFSet.{u} → ZFSet.{u}, Supplies A fun N Q ↦ Q.P = a N.carrier ∧ Q.le = b N.carrier

/-- The iterand which destroys Souslin trees is determined by the model. -/
theorem isDetermined_treePoset (hκ : κ ∈ M.carrier) (ho : κ.IsOrdinal) :
    IsDetermined (TreePoset.iterSpec M hκ ho) := by
  classical
  refine ⟨fun V ↦ if h : TransitiveModel V then
      (@TreePoset.orderPoset V h (aleph1In M.carrier)).P else ∅,
    fun V ↦ if h : TransitiveModel V then
      (@TreePoset.orderPoset V h (aleph1In M.carrier)).le else ∅,
    (supplies_treePoset hκ ho).mono fun N Q h ↦ ?_⟩
  have := N.model
  subst h
  constructor <;> simp only [dite_eq_left this]

/-- An iteration which mixes two determined iterands is invariant. -/
theorem invariant_mix {A B : CSIterSpec M κ} {X : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hA : IsDetermined A) (hB : IsDetermined B) (x : ZFSet.{u}) : Invariant (mix A B hX) x := by
  obtain ⟨a, a', hA⟩ := hA
  obtain ⟨b, b', hB⟩ := hB
  intro c hc _ K K' hK hK' h
  have hN : (M.extend _ hK).carrier = (M.extend _ hK').carrier := h
  by_cases hcX : c ∈ X
  · obtain ⟨h1, h2⟩ := mix_of_mem hX hA hc hcX hK
    obtain ⟨h3, h4⟩ := mix_of_mem hX hA hc hcX hK'
    exact ⟨h1.trans ((congrArg a hN).trans h3.symm), h2.trans ((congrArg a' hN).trans h4.symm)⟩
  · obtain ⟨h1, h2⟩ := mix_of_notMem hX hB hc hcX hK
    obtain ⟨h3, h4⟩ := mix_of_notMem hX hB hc hcX hK'
    exact ⟨h1.trans ((congrArg b hN).trans h3.symm), h2.trans ((congrArg b' hN).trans h4.symm)⟩

/-- **The unpredictability principle without Souslin trees.** -/
theorem unpredictabilityPrinciple_souslinFree {A : CSIterSpec M (aleph2In M.carrier)}
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hd : IsDetermined A)
    {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) {c e : ZFSet.{u}} (hc : c ∈ M.carrier)
    (he : e ∈ M.carrier) (hi : Supplies A (HasInvolution T c e)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  have hE := evens_mem A.κ_mem
  obtain ⟨Z, hZ⟩ := exists_swapSystem (S := souslinFree A) hT hc he isLimitOrdinal_aleph2In.2.2
    fun d hd hd0 hdl K hK ↦ mix_of_mem hE hi hd
      (mem_evens_of_isLimitOrdinal hd ⟨isOrdinal_aleph2In.mem hd, hd0, hdl⟩) hK
  exact unpredictabilityPrinciple (allPic_souslinFree hA) hCH
    (invariant_mix hE hd (isDetermined_treePoset _ _) ∅) hZ hG

/-! ### Cohen forcing -/

/-- The possible first entries of a finite binary sequence. -/
private noncomputable def bit (b : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair ∅ b

/-- Change the first value of a finite binary sequence. -/
private noncomputable def flip (s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ (z = bit ∅ ∧ bit (zfNat 1) ∈ s) ∨ (z = bit (zfNat 1) ∧ bit ∅ ∈ s) ∨
    (z ≠ bit ∅ ∧ z ≠ bit (zfNat 1) ∧ z ∈ s)) (insert (bit ∅) (insert (bit (zfNat 1)) s))

private theorem bit_ne : bit ∅ ≠ bit (zfNat.{u} 1) := fun h ↦
  empty_ne_zfNat_one (ZFSet.pair_inj.mp h).2

private theorem mem_flip {s z : ZFSet.{u}} : z ∈ flip s ↔ (z = bit ∅ ∧ bit (zfNat 1) ∈ s) ∨
    (z = bit (zfNat 1) ∧ bit ∅ ∈ s) ∨ (z ≠ bit ∅ ∧ z ≠ bit (zfNat 1) ∧ z ∈ s) := by
  rw [flip, ZFSet.mem_sep, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨h.elim (fun h ↦ .inl h.1)
    fun h ↦ .inr (h.elim (fun h ↦ .inl h.1) fun h ↦ .inr h.2.2), h⟩⟩

private theorem flip_flip (s : ZFSet.{u}) : flip (flip s) = s := by
  have h := bit_ne.{u}
  ext z
  by_cases h0 : z = bit ∅
  · subst h0
    simp [mem_flip, h, h.symm]
  · by_cases h1 : z = bit (zfNat 1)
    · subst h1
      simp [mem_flip, h, h.symm]
    · simp [mem_flip, h0, h1]

private theorem flip_mono {s t : ZFSet.{u}} (h : s ⊆ t) : flip s ⊆ flip t := fun z hz ↦ by
  rw [mem_flip] at hz ⊢
  exact hz.imp (.imp_right (@h _)) (.imp (.imp_right (@h _)) (.imp_right (.imp_right (@h _))))

private theorem flip_mem {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) : flip s ∈ rndBinSeqs.{u} := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := mem_zfNat_two_iff.mpr (.inl rfl)
  have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := mem_zfNat_two_iff.mpr (.inr rfl)
  have hfn := isFunction_of_isFunc hf
  refine mem_finSeqs.mpr ⟨n, hn, fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · rcases mem_flip.mp hz with ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨-, -, h⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hf.1 h)).1, h0⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hf.1 h)).1, h1⟩
    · exact hf.1 h
  · obtain ⟨b, hb, hu⟩ := hf.2 i hi
    by_cases hi0 : i = ∅
    · subst hi0
      rcases mem_zfNat_two_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hb)).2 with rfl | rfl
      · refine ⟨zfNat 1, mem_flip.mpr (.inr (.inl ⟨rfl, hb⟩)), fun y hy ↦ ?_⟩
        rcases mem_flip.mp hy with ⟨-, h⟩ | ⟨h, -⟩ | ⟨h, -, h'⟩
        · exact (empty_ne_zfNat_one (hu _ h).symm).elim
        · exact (ZFSet.pair_inj.mp h).2
        · exact (h (congrArg (ZFSet.pair ∅) (hu _ h'))).elim
      · refine ⟨∅, mem_flip.mpr (.inl ⟨rfl, hb⟩), fun y hy ↦ ?_⟩
        rcases mem_flip.mp hy with ⟨h, -⟩ | ⟨-, h⟩ | ⟨-, h, h'⟩
        · exact (ZFSet.pair_inj.mp h).2
        · exact (empty_ne_zfNat_one (hu _ h)).elim
        · exact (h (congrArg (ZFSet.pair ∅) (hu _ h'))).elim
    · have hne (y c : ZFSet.{u}) : ZFSet.pair i y ≠ bit c := fun h ↦ hi0 (ZFSet.pair_inj.mp h).1
      refine ⟨b, mem_flip.mpr (.inr (.inr ⟨hne _ _, hne _ _, hb⟩)), fun y hy ↦ ?_⟩
      rcases mem_flip.mp hy with ⟨h, -⟩ | ⟨h, -⟩ | ⟨-, -, h⟩
      exacts [(hne _ _ h).elim, (hne _ _ h).elim, hu _ h]

/-- The graph of the map which changes the first value. -/
private noncomputable def flipGraph : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ t = flip s) rndBinSeqs rndBinSeqs

private theorem flipGraph_mem : flipGraph.{u} ∈ M.carrier := by
  have := M.model
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have ha : bit ∅ ∈ M.carrier := pair_mem h0 h0
  have hb : bit (zfNat.{u} 1) ∈ M.carrier := pair_mem h0 (trans hw (zfNat_mem_omega 1))
  let R (s t : ZFSet.{u}) := (bit ∅ ∈ t ↔ bit (zfNat 1) ∈ s) ∧ (bit (zfNat 1) ∈ t ↔ bit ∅ ∈ s) ∧
    (∀ z ∈ s, z = bit ∅ ∨ z = bit (zfNat 1) ∨ z ∈ t) ∧
      ∀ z ∈ t, z = bit ∅ ∨ z = bit (zfNat 1) ∨ z ∈ s
  have hR : Definable2 M.carrier R := by zfdef
  refine pairSep_mem (hR.of_iff fun ρ _ ↦ ?_) rndBinSeqs_mem rndBinSeqs_mem
  generalize ρ 0 = s
  generalize ρ 1 = t
  have h := bit_ne.{u}
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    ext z
    rw [mem_flip]
    by_cases hz : z = bit ∅
    · subst hz
      simp [h1, h]
    · by_cases hz' : z = bit (zfNat 1)
      · subst hz'
        simp [h2, h.symm]
      · have h3 := h3 z
        have h4 := h4 z
        tauto
  · rintro rfl
    refine ⟨?_, ?_, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · simp [mem_flip, h]
    · simp [mem_flip, h.symm]
    · rw [mem_flip]
      tauto
    · rw [mem_flip] at hz
      tauto

private theorem mem_flipGraph {s t : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u})
    (ht : t ∈ rndBinSeqs.{u}) : ZFSet.pair s t ∈ flipGraph ↔ t = flip s := by
  rw [flipGraph, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a, -, b, -, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact h
  · exact fun h ↦ ⟨s, hs, t, ht, rfl, h⟩

/-- Changing the first value is an involution of Cohen forcing. -/
private theorem hasInvolution_cohen {N : CTM.{u}} (hN : M.carrier ⊆ N.carrier) :
    HasInvolution (fun _ p q c ↦ ZFSet.pair p q ∈ c) flipGraph {bit ∅} N
      ((cohenBounded M).poset hN) := by
  have h0 : ({bit ∅} : ZFSet.{u}) ∈ rndBinSeqs.{u} := by
    have h := snoc_mem_rndBinSeqs empty_mem_rndBinSeqs.{u} (mem_zfNat_two_iff.mpr (.inl rfl))
    have hd : dom (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hz
      exact ZFSet.notMem_empty _ hy
    have he : snoc (∅ : ZFSet.{u}) ∅ = {bit ∅} := by
      ext z
      rw [mem_snoc, hd, ZFSet.mem_singleton]
      exact ⟨fun h ↦ h.resolve_right (ZFSet.notMem_empty z), .inl⟩
    exact he ▸ h
  have hle (p q : ZFSet.{u}) := cohenBounded_le (s := p) (t := q) hN
  refine ⟨flip, ?_, ?_, fun p q h ↦ ?_, ?_, ?_⟩
  · rw [cohenBounded_P]
    exact fun p hp ↦ ⟨flip_mem hp, flip_flip p⟩
  · rw [cohenBounded_P]
    exact fun p hp q hq ↦ mem_flipGraph hp hq
  · obtain ⟨h1, h2, h3⟩ := (hle p q).mp h
    exact (hle _ _).mpr ⟨flip_mem h1, flip_mem h2, flip_mono h3⟩
  · rw [cohenBounded_P]
    exact h0
  · rintro ⟨r, -, h1, h2⟩
    obtain ⟨hr, -, h1⟩ := (hle _ _).mp h1
    obtain ⟨-, -, h2⟩ := (hle _ _).mp h2
    obtain ⟨n, -, hf⟩ := mem_finSeqs.mp hr
    exact empty_ne_zfNat_one ((isFunction_of_isFunc hf).2 _ _ _ (h1 (ZFSet.mem_singleton.mpr rfl))
      (h2 (mem_flip.mpr (.inr (.inl ⟨rfl, ZFSet.mem_singleton.mpr rfl⟩)))))

/-- The Cohen iterand is determined by the model, and even constant. -/
private theorem isDetermined_cohen (hκ : κ ∈ M.carrier) (ho : κ.IsOrdinal) :
    IsDetermined (cohenSpec M hκ ho) := by
  refine ⟨fun _ ↦ rndBinSeqs, fun _ ↦ ZFSet.pairSep (fun s t ↦ t ⊆ s) rndBinSeqs rndBinSeqs,
    (cohenBounded M).supplies hκ ho fun N hN ↦ ⟨cohenBounded_P hN, ?_⟩⟩
  ext z
  rw [ZFSet.mem_pairSep]
  constructor
  · intro hz
    obtain ⟨s, -, t, -, rfl⟩ := ZFSet.mem_prod.mp (((cohenBounded M).poset hN).le_subset hz)
    obtain ⟨h1, h2, h3⟩ := (cohenBounded_le hN).mp hz
    exact ⟨s, h1, t, h2, rfl, h3⟩
  · rintro ⟨s, h1, t, h2, rfl, h3⟩
    exact (cohenBounded_le hN).mpr ⟨h1, h2, h3⟩

/-- **The unpredictability principle in the Cohen model without Souslin trees.** There is one
countable transitive model with the profile `𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, without
Souslin trees, in which `𝔠 = ℵ₂`, `2^ℵ₁ > 𝔠` and the unpredictability principle hold. -/
theorem realised_noSouslin_cohen_power_unpredictable : ∃ N : CTM.{u},
    (withoutTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
        UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have := M.model
  have hCH := hM.ch
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  have hA := supplies_cohen_isPicIn M hκ ho
  have hAll := allPic_souslinFree hA
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree (cohenSpec M hκ ho))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hp, hS, hQ⟩ := souslinFree_spec hCH (hM.large rfl) hA
    (supplies_cohen_addsReal M hκ ho) hG
  have hn := souslinFree_meagreUniformityEqAleph1In hCH (supplies_cohen_rowPreserving M _ _) hG
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_left
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hv : InvariantValues (M.extend _ hG).carrier true false true true false false false :=
    .of_large (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
      (iff_of_false Bool.false_ne_true (not_not_intro hb))
      (iff_of_true rfl hcov) (iff_of_false Bool.false_ne_true (not_not_intro hn))
      (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
      (not_borelIn_of_boundingNumberEqAleph1In hb)
  refine ⟨M.extend _ hG, holds_withoutTree (hv.cell_withoutTree true hc (iff_of_true rfl hp)) hS hQ,
    hc, hp, ?_⟩
  exact unpredictabilityPrinciple_souslinFree hCH hA (isDetermined_cohen hκ ho)
    (PureDelta0.pair_mem 0 1 2).toPureFormula flipGraph_mem
    (singleton_mem (pair_mem (empty_mem _) (empty_mem _)))
    ((cohenBounded M).supplies hκ ho fun _ hN ↦ hasInvolution_cohen hN) hG

end TopologyByExample.Forcing.Unpredictable
