/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CollapsedBernsteinProducts
public import TopologyByExample.Theorems.LeafBundle015
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.DendriteArcAttachments
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.TinyBundle066
import all TopologyByExample.Spaces.CollapsedBernsteinProducts

/-!
# Identifying a discrete family of vertical lines in a Bernstein square

Identify all the vertical lines over a closed discrete set pointwise in the
second coordinate. The quotient topology is finer than the product topology
of the collapsed Bernstein set with the original set. It is sequential, while
the ordinary product is not. The quotient is not Fréchet–Urysohn. Rows of
points converge to points on the identified line, and these limits converge
to a further point that no sequence drawn from the rows can reach.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ

namespace TopologyByExample.SequentialBernstein

local notation "B" => BernsteinPlane.carrier
local notation "D" => CollapsedBernstein.collapsedSet
local notation "C" => CollapsedBernstein.Space

/-- The pairs in the quotient, with topology induced by the quotient map below. -/
def Space := C × B

/-- Identify all points of each horizontal copy of the closed discrete set. -/
def mk (u : B × B) : Space := (Collapse.mk D u.1, u.2)

instance : TopologicalSpace Space := coinduced mk inferInstance

private theorem spec : (D).Infinite ∧ IsClosed D ∧ IsDiscrete D :=
  CollapsedBernstein.exists_set.choose_spec

private theorem quotient : IsQuotientMap mk :=
  ⟨⟨rfl⟩, Collapse.surjective_mk.prodMap surjective_id⟩

private theorem cont : Continuous mk := quotient.continuous

private def forget : Space → C × B := fun z ↦ z

private theorem continuous_forget : Continuous forget :=
  quotient.continuous_iff.mpr (Collapse.continuous_mk.prodMap continuous_id)

instance : T1Space Space :=
  ⟨fun z ↦ by
    have he : ({z} : Set Space) = forget ⁻¹' {forget z} := rfl
    rw [he]
    exact isClosed_singleton.preimage continuous_forget⟩

private def d : B := spec.1.nonempty.choose

private theorem hd : d ∈ D := spec.1.nonempty.choose_spec

private def line (b : B) : Space := mk (d,b)

private theorem line_eq {u : B × B} (hu : u.1 ∈ D) : mk u = line u.2 :=
  Prod.ext (Collapse.mk_eq_mk_of_mem hu hd) rfl

private theorem continuous_line : Continuous line :=
  cont.comp (continuous_const.prodMk continuous_id)

private def trim (U : Set (B × B)) (W : Set B) := U \ (D ×ˢ Wᶜ)

private theorem separator {F : Set Space} {U : Set (B × B)} {W : Set B}
    (ho : IsOpen U) (hw : IsOpen W) (hf : line ⁻¹' F ⊆ W)
    (hu : mk ⁻¹' F ∪ (D ×ˢ closure W) ⊆ U) :
    IsOpen (mk '' trim U W) ∧ F ⊆ mk '' trim U W ∧ mk ⁻¹' (mk '' trim U W) ⊆ U := by
  have he : mk ⁻¹' (mk '' trim U W) = trim U W := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro ⟨a,b⟩ ⟨⟨c,e⟩,hc,h⟩
    have hq : Collapse.mk D c = Collapse.mk D a := congrArg (fun p ↦ (forget p).1) h
    have he : e = b := congrArg (fun p ↦ (forget p).2) h
    subst e
    rcases Collapse.mk_eq_mk_iff.mp hq with rfl | ⟨h₁,h₂⟩
    · exact hc
    have hb : b ∈ W := by_contra fun hn ↦ hc.2 ⟨h₁,hn⟩
    exact ⟨hu (Or.inr ⟨h₂,subset_closure hb⟩),fun h ↦ h.2 hb⟩
  refine ⟨quotient.isOpen_preimage.mp (by
    rw [he]
    exact ho.sdiff (spec.2.1.prod hw.isClosed_compl)), ?_, by rw [he]; exact sdiff_subset⟩
  intro z hz
  obtain ⟨u,rfl⟩ := quotient.surjective z
  refine ⟨u, ⟨hu (Or.inl hz),fun h ↦ h.2 (hf ?_)⟩,rfl⟩
  exact (show line u.2 ∈ F from line_eq h.1 ▸ hz)

instance : NormalSpace Space := by
  refine ⟨fun F G hF hG hFG ↦ ?_⟩
  have hf := hF.preimage continuous_line
  have hg := hG.preimage continuous_line
  obtain ⟨A,H,ha,hh,hfa,hgh,hah⟩ := normal_separation hf hg (hFG.preimage _)
  obtain ⟨W,hw,hfw,hwa⟩ := normal_exists_closure_subset hf ha hfa
  obtain ⟨Z,hz,hgz,hzh⟩ := normal_exists_closure_subset hg hh hgh
  have he : Disjoint (mk ⁻¹' F ∪ (D ×ˢ closure W)) (mk ⁻¹' G ∪ (D ×ˢ closure Z)) := by
    refine disjoint_left.mpr fun u h₁ h₂ ↦ ?_
    rcases h₁ with h₁|h₁ <;> rcases h₂ with h₂|h₂
    · exact disjoint_left.mp hFG h₁ h₂
    · exact disjoint_left.mp hah (hfa (show line u.2 ∈ F from line_eq h₂.1 ▸ h₁)) (hzh h₂.2)
    · exact disjoint_left.mp hah (hwa h₁.2) (hgh (show line u.2 ∈ G from line_eq h₁.1 ▸ h₂))
    · exact disjoint_left.mp hah (hwa h₁.2) (hzh h₂.2)
  obtain ⟨U,V,hu,hv,hU,hV,hd⟩ := normal_separation
    ((hF.preimage cont).union (spec.2.1.prod isClosed_closure))
    ((hG.preimage cont).union (spec.2.1.prod isClosed_closure)) he
  obtain ⟨ho,hf,hu'⟩ := separator hu hw hfw hU
  obtain ⟨hp,hg,hv'⟩ := separator hv hz hgz hV
  refine ⟨_,_,ho,hp,hf,hg,disjoint_left.mpr fun z h₁ h₂ ↦ ?_⟩
  obtain ⟨u,rfl⟩ := quotient.surjective z
  exact disjoint_left.mp hd (hu' h₁) (hv' h₂)


instance : Nonempty Space := ⟨line d⟩

instance : ConnectedSpace Space := by
  have : ConnectedSpace B := ⟨inferInstance⟩
  exact quotient.surjective.connectedSpace cont

instance : LocallyConnectedSpace Space := by
  have := BernsteinPlane.locallyConnectedSpace
  exact quotient.isCoinducing.locallyConnectedSpace

instance : SequentialSpace Space := quotient.sequentialSpace

instance : TotallyPathDisconnectedSpace Space := by
  refine ⟨fun x y h ↦ ?_⟩
  have h₁ := (h.map continuous_forget).map continuous_fst
  have h₂ := (h.map continuous_forget).map continuous_snd
  exact Prod.ext (TotallyPathDisconnectedSpace.eq_of_joined _ _ h₁)
    (BernsteinPlane.totally_path_disconnected.eq_of_joined _ _ h₂)

instance : CountableNetwork Space :=
  CountableNetwork.of_two_pieces cont cont (by rw [quotient.surjective.range_eq, union_self])

instance : LindelofSpace Space := by
  have := CountableNetwork.hereditarilyLindelof (X := Space)
  infer_instance

instance : SeparableSpace Space := quotient.surjective.denseRange.separableSpace cont

instance : PerfectlyNormalSpace Space := by
  have := CountableNetwork.hereditarilyLindelof (X := Space)
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

private theorem continuous_snd' : Continuous (fun x : Space ↦ (forget x).2) :=
  continuous_snd.comp continuous_forget

/-- The second coordinate is an open continuous surjection onto a meagre space. -/
theorem meagre : ¬¬IsMeagre (univ : Set Space) := by
  have ho : IsOpenMap (fun x : Space ↦ (forget x).2) := by
    intro U hu
    have he : (fun x ↦ (forget x).2) '' U = Prod.snd '' (mk ⁻¹' U) := by
      rw [← image_preimage_eq U quotient.surjective, image_image]
      simp only [image_preimage_eq U quotient.surjective]
      rfl
    rw [he]
    exact isOpenMap_snd _ (hu.preimage cont)
  apply not_not.mpr
  simpa using BernsteinPlane.isMeagre_univ.preimage_of_isOpenMap continuous_snd' ho

/-- The second coordinate rules out a countable cover by compact sets. -/
theorem not_sigmaCompact : ¬ SigmaCompactSpace Space := by
  intro h
  have hs : Surjective (fun x : Space ↦ (forget x).2) := fun b ↦ ⟨line b, rfl⟩
  have hh := isSigmaCompact_univ.image continuous_snd'
  rw [image_univ,hs.range_eq] at hh
  exact BernsteinPlane.not_sigmaCompactSpace ⟨hh⟩

/-- The vertical line and the original square have cardinality continuum. -/
theorem card : #Space = 𝔠 := by
  refine le_antisymm ((mk_le_of_surjective quotient.surjective).trans ?_) ?_
  · simp [mk_prod, BernsteinPlane.cardinal_carrier,continuum_mul_self]
  · rw [← BernsteinPlane.cardinal_carrier]
    exact mk_le_of_surjective (show Surjective (fun x : Space ↦ (forget x).2) from
      fun b ↦ ⟨line b,rfl⟩)


/-- The row limits converge along the identified line, but no single sequence suffices. -/
theorem not_frechet : ¬FrechetUrysohnSpace Space := by
  classical
  intro h
  have : Nontrivial B := by
    rw [← Cardinal.one_lt_iff_nontrivial, BernsteinPlane.cardinal_carrier]
    exact Cardinal.one_lt_aleph0.trans_le Cardinal.aleph0_le_continuum
  have : ConnectedSpace B := ⟨inferInstance⟩
  have hd' : ¬DiscreteTopology B :=
    fun _ ↦ not_subsingleton B subsingleton_of_preconnected_totallyDisconnected
  obtain ⟨v,y,hv,hne⟩ := exists_tendsto_ne_of_not_discreteTopology hd'
  let e := spec.1.natEmbedding
  obtain ⟨x,hx,hlim,hb⟩ := sequences spec.2.2 e
  have hl : LocallyFinite fun n ↦ range (x n) :=
    (small_rows spec.2.1 spec.2.2 e).subset fun n ↦ range_subset_iff.mpr (hb n)
  let A := range fun p : ℕ × ℕ ↦ mk (x p.1 p.2,v p.1)
  have hcl : line y ∈ closure A := by
    refine isClosed_closure.mem_of_tendsto ((continuous_line.tendsto y).comp hv)
      (Eventually.of_forall fun n ↦ ?_)
    have he : mk (e n,v n) = line (v n) := line_eq (e n).property
    change line (v n) ∈ closure A
    rw [← he]
    refine mem_closure_of_tendsto ((cont.tendsto _).comp
      ((hlim n).prodMk_nhds tendsto_const_nhds)) (Eventually.of_forall fun m ↦ ?_)
    exact ⟨(n,m),rfl⟩
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp hcl
  choose p hp using hu
  have hy := (continuous_snd'.tendsto _).comp ht
  let J (n : ℕ) := {j | (p j).1 = n}
  have hj (n) : (J n).Finite := by
    have hh : {j | (forget (u j)).2 = v n}.Finite := by
      have hco := hy.eventually (isClosed_singleton.isOpen_compl.mem_nhds
        (show (forget (line y)).2 ∉ {v n} from Ne.symm (hne n)))
      rw [← Nat.cofinite_eq_atTop] at hco
      exact (show {j | (forget (u j)).2 ≠ v n}ᶜ.Finite from hco).subset
        fun _ hj h ↦ h hj
    apply hh.subset
    intro j h
    change (forget (u j)).2 = v n
    rw [← hp j]
    exact congrArg v h
  let F (n : ℕ) := (fun j ↦ x n (p j).2) '' J n
  have hf : IsClosed (⋃ n, F n) := by
    refine (hl.subset fun n ↦ ?_).isClosed_iUnion fun n ↦ ((hj n).image _).isClosed
    rintro z ⟨j,_,rfl⟩
    exact mem_range_self _
  have hm := (Collapse.isClosedMap_mk spec.2.1 _ hf).mem_of_tendsto
    (((continuous_fst.comp continuous_forget).tendsto _).comp ht)
    (Eventually.of_forall fun j ↦ by
      refine ⟨x (p j).1 (p j).2, mem_iUnion.mpr ⟨(p j).1, j, rfl, rfl⟩, ?_⟩
      exact congrArg (fun z ↦ (forget z).1) (hp j))
  obtain ⟨z,hz,he⟩ := hm
  have hd' : z ∈ D := Collapse.mem_of_mk_eq_mk_of_mem he hd
  obtain ⟨n,j,_,rfl⟩ := mem_iUnion.mp hz
  exact hx _ _ hd'

/-- The common line already rules out a countable dispersion set. -/
theorem no_dispersion : ¬HasCountableDispersionSet Space := by
  intro h
  obtain ⟨S,hs,ht⟩ := h.exists_set
  have hi : Injective line := fun _ _ he ↦ congrArg (fun z ↦ (forget z).2) he
  apply Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
  refine ⟨line ⁻¹' S,hs.preimage hi,?_⟩
  exact isTotallyDisconnected_of_image continuous_line.continuousOn hi
    (fun t ht' ↦ ht t (ht'.trans (image_subset_iff.mpr fun _ h ↦ h)))

end TopologyByExample.SequentialBernstein
