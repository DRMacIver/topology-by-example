/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Resolved.Interleaved
import TopologyByExample.OpenProblems.Resolved.NbhdSystem
import TopologyByExample.Theorems.CollectionwiseNormal
import Mathlib.Tactic

/-!
# A normal para-Lindelöf Moore space with a σ-locally countable base

Use a single copy of the lower sequences in the construction of
`Resolved.InterleavedSpace`. Each isolated point links two sequences in this copy.
Interleaving bounds the number of basic sets of any fixed level meeting a sufficiently
small neighbourhood. With the Q-set property on finite powers we can shrink a cover
so that only equal levels meet. For binary covers we can also ensure agreement on a
choice of side. The discrete family of fibres at the first coordinate has no disjoint
open expansion.

Navy obtained a para-Lindelöf nonmetrizable normal Moore space under Martin's axiom and the
failure of the continuum hypothesis, and W. Fleissner obtained one under the continuum
hypothesis.

## References

* E. Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas, 2003, pp. 136–137.

The points, the neighbourhood system, the proofs of the `T₁` and Moore properties and the use of
linked sequences against disjoint expansions adapt code from `Resolved.InterleavedSpace`, written
by Claude Opus 5.6 (Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LinkedMoore

open QSetPowers Interleaved

private abbrev Seq := {f : ℕ → OmegaOne // StrictMono f}

private inductive Point (x : OmegaOne → ℕ → Bool) : Type
  | line (f : Seq)
  | pair (n : ℕ) (q : Bool → Seq)

open Point

variable {x : OmegaOne → ℕ → Bool}

private def ball (k : ℕ) : Point x → Set (Point x)
  | line f => {w | match w with
    | line g => Agree (k + 1) g f
    | pair n q => k < n ∧ Linked x n (q false) (q true) ∧ ∃ i, Agree (k + 1) (q i) f}
  | pair n q => {pair n q}

private def sys (x : OmegaOne → ℕ → Bool) : NbhdSystem (Point x) where
  g := ball
  self n z := by
    cases z
    exacts [fun _ _ ↦ rfl, rfl]
  anti z m n hmn w hw := by
    cases z with
    | pair n q => exact hw
    | line f =>
      cases w with
      | line g => exact Agree.mono hw (Nat.succ_le_succ hmn)
      | pair l q =>
        obtain ⟨i, hi⟩ := hw.2.2
        exact ⟨hmn.trans_lt hw.1, hw.2.1, i, hi.mono (Nat.succ_le_succ hmn)⟩
  nbhd n z w hw := by
    cases z with
    | pair l q =>
      obtain rfl : w = pair l q := hw
      exact ⟨0, Subset.rfl⟩
    | line f =>
      cases w with
      | pair m q => exact ⟨0, singleton_subset_iff.mpr hw⟩
      | line g =>
        refine ⟨n, fun u hu ↦ ?_⟩
        cases u with
        | line h => exact Agree.trans hu hw
        | pair m q =>
          obtain ⟨i, hi⟩ := hu.2.2
          exact ⟨hu.1, hu.2.1, i, hi.trans hw⟩

private instance : TopologicalSpace (Point x) := (sys x).topology
private instance : (sys x).Compatible := ⟨rfl⟩
private instance : FirstCountableTopology (Point x) :=
  ⟨fun z ↦ ((sys x).hasBasis z).isCountablyGenerated⟩

private def N (x : OmegaOne → ℕ → Bool) (k : ℕ) (f : Seq) := (sys x).g k (line f)

private theorem Ncongr {f g : Seq} {k : ℕ} (h : Agree (k + 1) f g) :
    N x k f = N x k g := by
  have aux {a b : Seq} (h : Agree (k + 1) a b) : N x k a ⊆ N x k b := by
    rintro (c | ⟨n, q⟩) hc
    · exact Agree.trans hc h
    obtain ⟨i, hi⟩ := hc.2.2
    exact ⟨hc.1, hc.2.1, i, hi.trans h⟩
  exact Subset.antisymm (aux h) (aux h.symm)

private theorem line_mem (f : Seq) (k : ℕ) : line f ∈ N x k f := (sys x).self _ _

private theorem isOpen_pair (n q) : IsOpen ({pair n q} : Set (Point x)) :=
  (sys x).isOpen 0 (pair n q)

private instance : T1Space (Point x) := by
  refine (sys x).t1Space fun z w hzw ↦ ?_
  cases z with
  | pair n q => exact ⟨0, fun h ↦ hzw (show w = pair n q from h).symm⟩
  | line f =>
    cases w with
    | pair n q => exact ⟨n, fun h ↦ (lt_irrefl n) h.1⟩
    | line g =>
      have hne : g.val ≠ f.val := fun he ↦ hzw (congrArg line (Subtype.ext he).symm)
      obtain ⟨p, hp⟩ := ne_iff.mp hne
      exact ⟨p, fun h ↦ hp (h p (Nat.lt_succ_self p))⟩

private theorem moore [RegularSpace (Point x)] : IsMooreSpace (Point x) := by
  refine ⟨inferInstance, inferInstance, fun n ↦ range ((sys x).g n), fun n ↦ ⟨?_, ?_⟩,
    fun z U hU hz ↦ ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (sys x).isOpen n z
  · exact eq_univ_of_forall fun z ↦ ⟨_, mem_range_self z, (sys x).self n z⟩
  cases z with
  | pair m q =>
    refine ⟨m, sUnion_subset ?_⟩
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    cases y with
    | line f => exact absurd hy.1 (lt_irrefl m)
    | pair l r =>
      rintro _ rfl
      exact (show pair m q = pair l r from hy) ▸ hz
  | line f =>
    obtain ⟨n, hn⟩ := (sys x).isOpen_iff.mp hU _ hz
    refine ⟨n, sUnion_subset ?_⟩
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    cases y with
    | pair m q => cases (show (line f : Point x) = pair m q from hy)
    | line g => exact (Ncongr (x := x) (f := f) (g := g) hy).ge.trans hn

private theorem not_para [T2Space (Point x)] : ¬ ParacompactSpace (Point x) := by
  classical
  intro hp
  have : CollectionwiseNormalSpace (Point x) := collectionwiseNormalSpace_of_paracompactSpace
  let F (i : OmegaOne) : Set (Point x) := {z | ∃ f : Seq, z = line f ∧ f.val 0 = i}
  have hc (i) : IsClosed (F i) := by
    refine isOpen_compl_iff.mp ((sys x).isOpen_iff.mpr fun z hz ↦ ⟨0, ?_⟩)
    rintro _ hw ⟨f, rfl, he⟩
    cases z with
    | pair n q => cases (show (line f : Point x) = pair n q from hw)
    | line g => exact hz ⟨g, rfl, (hw 0 Nat.zero_lt_one).symm.trans he⟩
  have hd : TopologyByExample.IsDiscreteFamily F := by
    intro z
    refine ⟨_, (sys x).isOpen 0 z, (sys x).self _ _, ?_⟩
    rintro i j ⟨_, h, f, rfl, rfl⟩ ⟨_, h', g, rfl, rfl⟩
    cases z with
    | pair n q => cases (show (line f : Point x) = pair n q from h)
    | line b => exact (h 0 Nat.zero_lt_one).trans (h' 0 Nat.zero_lt_one).symm
  obtain ⟨U, ho, hs, hh⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hc hd
  choose k hk using fun f : Seq ↦ (sys x).isOpen_iff.mp (ho (f.val 0)) (line f)
    (hs _ ⟨f, rfl, rfl⟩)
  obtain ⟨a, b, n, ha, hb, hka, hkb, h⟩ := exists_linked x fun f ↦
    if hf : StrictMono f then k ⟨f, hf⟩ + 1 else 0
  rw [dite_eq_left ha] at hka
  rw [dite_eq_left hb] at hkb
  let q : Bool → Seq := fun i ↦ if i then ⟨b, hb⟩ else ⟨a, ha⟩
  exact disjoint_left.mp (hh h.1)
    (hk ⟨a, ha⟩ (a := pair n q) ⟨hka, h, false, fun _ _ ↦ rfl⟩)
    (hk ⟨b, hb⟩ ⟨hkb, h, true, fun _ _ ↦ rfl⟩)

private def layer (x : OmegaOne → ℕ → Bool) (m : ℕ) : Set (Set (Point x)) :=
  range (N x m) ∪ range (fun q ↦ {pair m q})

private theorem bound {m : ℕ} {f g : Seq}
    (h : (N x (m + 1) f ∩ N x m g).Nonempty) : ∀ i ≤ m, g.val i < f.val (m + 1) := by
  intro i hi
  have same (he : g.val i = f.val i) : g.val i < f.val (m + 1) :=
    he.trans_lt (f.property (Nat.lt_succ_of_le hi))
  obtain ⟨z, hz, hz'⟩ := h
  cases z with
  | line w =>
    exact same ((hz' i (Nat.lt_succ_of_le hi)).symm.trans (hz i (by omega)))
  | pair n q =>
    obtain ⟨a, ha⟩ := hz.2.2
    obtain ⟨b, hb⟩ := hz'.2.2
    have h₁ := hb i (Nat.lt_succ_of_le hi)
    by_cases he : a = b
    · subst b
      exact same (h₁.symm.trans (ha i (by omega)))
    have h₂ := hz.2.1.2.2 i (lt_of_le_of_lt (Nat.succ_le_succ hi) hz.1)
    have h₃ : (q b).val i < (q a).val (i + 1) := by
      cases a <;> cases b
      exacts [(he rfl).elim, h₂.2, h₂.1, (he rfl).elim]
    rw [h₁, ha _ (by omega)] at h₃
    exact h₃.trans_le (f.property.monotone (Nat.succ_le_succ hi))

private theorem count_lower (m : ℕ) (f : Seq) :
    {U ∈ layer x m | (N x (m + 1) f ∩ U).Nonempty}.Countable := by
  let E := {U ∈ layer x m | (N x (m + 1) f ∩ U).Nonempty}
  have aux (U : E) : ∃ g : Seq, N x m g = U.val ∧ ∀ i ≤ m, g.val i < f.val (m + 1) := by
    obtain ⟨U, ⟨g, rfl⟩ | ⟨q, rfl⟩, h⟩ := U
    · exact ⟨g, rfl, bound h⟩
    obtain ⟨_, h', rfl⟩ := h
    exact (Nat.not_lt_of_ge (Nat.le_succ m) h'.1).elim
  choose g hg hb using aux
  have : Countable (Iio (f.val (m + 1))) := (OmegaOne.countable_Iio _).to_subtype
  let e (U : E) (i : Fin (m + 1)) : Iio (f.val (m + 1)) :=
    ⟨(g U).val i, hb U i (Nat.lt_succ_iff.mp i.isLt)⟩
  have inj : Injective e := by
    intro U V he
    apply Subtype.ext
    rw [← hg, ← hg]
    exact Ncongr fun i hi ↦ congrArg Subtype.val (congrFun he ⟨i, hi⟩)
  exact countable_coe_iff.mp inj.countable

private theorem count_upper (m n : ℕ) (q : Bool → Seq) :
    {U ∈ layer x m | pair n q ∈ U}.Countable := by
  refine ((countable_range (fun i ↦ N x m (q i))).insert {pair n q}).mono ?_
  rintro U ⟨⟨f, rfl⟩ | ⟨q', rfl⟩, h⟩
  · obtain ⟨i, hi⟩ := h.2.2
    exact Or.inr ⟨i, Ncongr hi⟩
  exact Or.inl (congrArg (fun z : Point x ↦ ({z} : Set (Point x)))
    (show (pair n q : Point x) = pair m q' from h).symm)

private theorem sigmaBase : PearlTopologyProceedings2.HasSigmaLocallyCountableBase (Point x) := by
  refine ⟨fun n ↦ layer x n, fun _ ↦ Subtype.val, ?_, ?_⟩
  · intro n z
    cases z with
    | line f =>
      refine ⟨N x (n + 1) f, (sys x).isOpen _ _, line_mem _ _,
        ((count_lower (x := x) n f).preimage (f := fun i : layer x n ↦ i.val)
          Subtype.val_injective).mono ?_⟩
      exact fun i h ↦ ⟨i.property, h⟩
    | pair m q =>
      refine ⟨{pair m q}, isOpen_pair _ _, rfl,
        ((count_upper (x := x) n m q).preimage (f := fun i : layer x n ↦ i.val)
          Subtype.val_injective).mono ?_⟩
      rintro i ⟨_, rfl, h⟩
      exact ⟨i.property, h⟩
  simp only [Subtype.range_coe]
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hU
    obtain ⟨n, ⟨f, rfl⟩ | ⟨q, rfl⟩⟩ := mem_iUnion.mp hU
    · exact (sys x).isOpen _ _
    exact isOpen_pair _ _
  intro z U hz hU
  cases z with
  | line f =>
    obtain ⟨n, hn⟩ := (sys x).isOpen_iff.mp hU _ hz
    exact ⟨N x n f, mem_iUnion.mpr ⟨n, Or.inl (mem_range_self f)⟩, line_mem _ _, hn⟩
  | pair m q =>
    exact ⟨{pair m q}, mem_iUnion.mpr ⟨m, Or.inr (mem_range_self q)⟩, rfl,
      singleton_subset_iff.mpr hz⟩

private theorem close_of_inter {f g : Seq} {m n : ℕ}
    (h : (N x m f ∩ N x n g).Nonempty) {k : ℕ} (hm : k ≤ m) (hn : k ≤ n) :
    Close x (k + 1) (max m n) f g := by
  intro i hi j hj
  obtain ⟨z, hz, hz'⟩ := h
  cases z with
  | line t => rw [← hz i (by omega), ← hz' i (by omega)]
  | pair l q =>
    obtain ⟨a, ha⟩ := hz.2.2
    obtain ⟨b, hb⟩ := hz'.2.2
    rw [← ha i (by omega), ← hb i (by omega)]
    have hL := hz.2.1.2.1 i (hi.trans_le (lt_of_le_of_lt hm hz.1)) j
      (hj.trans_le (max_le hz.1.le hz'.1.le))
    cases a <;> cases b
    exacts [rfl, hL, hL.symm, rfl]

variable (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
  (hCH : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) (hx : Injective x)

include hMA hCH hx

private theorem adjust (P : Set (Point x) → Prop) (K : Seq → ℕ) :
    ∃ R : Seq → ℕ, (∀ f, K f < R f) ∧ ∀ f g,
      (N x (R f) f ∩ N x (R g) g).Nonempty → ∀ m, m ≤ K f → m ≤ K g →
        P (N x m f) → P (N x m g) := by
  classical
  let S (m : ℕ) (a : ℕ → OmegaOne) := ∃ f : Seq, Agree (m + 1) a f ∧ P (N x m f)
  have hs (m) : Depends (m + 1) (S m) := by
    intro a b h
    exact propext ⟨fun ⟨f, hf, hp⟩ ↦ ⟨f, (Agree.symm h).trans hf, hp⟩,
      fun ⟨f, hf, hp⟩ ↦ ⟨f, Agree.trans h hf, hp⟩⟩
  choose k hk using fun m ↦ exists_separating hMA hCH hx mk_omegaOne _ (hs m)
  let R (f : Seq) := max (K f + 1) ((Finset.range (K f + 1)).sup (fun m ↦ k m f))
  have hr f : K f < R f := Nat.succ_le_iff.mp (le_max_left _ _)
  have hbound f m (hm : m ≤ K f) : k m f ≤ R f :=
    (Finset.le_sup (f := fun t ↦ k t f) (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))).trans
      (le_max_right _ _)
  refine ⟨R, hr, fun f g h m hm hn hf ↦ ?_⟩
  by_contra hg
  refine hk m f g ⟨f, fun _ _ ↦ rfl, hf⟩ ?_
    ((close_of_inter h (hm.trans (hr f).le) (hn.trans (hr g).le)).mono le_rfl
      (max_le_max (hbound _ _ hm) (hbound _ _ hn)))
  rintro ⟨a, ha, hp⟩
  exact hg ((Ncongr (f := g) (g := a) ha).symm ▸ hp)

private theorem partition (P Q : Set (Point x) → Prop) (hP : ∀ f, ∃ k, P (N x k f)) :
    ∃ K R : Seq → ℕ, (∀ f, K f < R f) ∧ (∀ f, P (N x (K f) f)) ∧
      ∀ f g, (N x (R f) f ∩ N x (R g) g).Nonempty →
        K f = K g ∧ (Q (N x (K f) f) → Q (N x (K g) g)) := by
  classical
  let K f := Nat.find (hP f)
  have h f : P (N x (K f) f) := Nat.find_spec (hP f)
  obtain ⟨R, hr, hr'⟩ := adjust hMA hCH hx P K
  obtain ⟨T, ht, ht'⟩ := adjust hMA hCH hx Q R
  refine ⟨K, T, fun f ↦ (hr f).trans (ht f), h, fun f g hfg ↦ ?_⟩
  have hle (f g) (hfg : (N x (T f) f ∩ N x (T g) g).Nonempty) : K g ≤ K f := by
    by_contra! hlt
    have hs : (N x (R f) f ∩ N x (R g) g).Nonempty :=
      hfg.mono (inter_subset_inter ((sys x).anti _ (ht f).le) ((sys x).anti _ (ht g).le))
    exact hlt.not_ge (Nat.find_min' (hP g) (hr' f g hs _ le_rfl hlt.le (h f)))
  have he := le_antisymm (hle g f (by rwa [inter_comm])) (hle f g hfg)
  refine ⟨he, ?_⟩
  rw [← he]
  exact ht' f g hfg _ (hr f).le (he.le.trans (hr g).le)

private theorem normal : NormalSpace (Point x) := by
  classical
  constructor
  intro A B ha hb hd
  let P (S : Set (Point x)) := S ⊆ Aᶜ ∨ S ⊆ Bᶜ
  let Q (S : Set (Point x)) := S ⊆ Bᶜ
  have h f : ∃ n, P (N x n f) := by
    by_cases h : line f ∈ A
    · obtain ⟨n, hn⟩ := (sys x).isOpen_iff.mp hb.isOpen_compl _ (disjoint_left.mp hd h)
      exact ⟨n, Or.inr hn⟩
    obtain ⟨n, hn⟩ := (sys x).isOpen_iff.mp ha.isOpen_compl _ h
    exact ⟨n, Or.inl hn⟩
  obtain ⟨K, R, hr, hh, he⟩ := partition hMA hCH hx P Q h
  let L (f) := Q (N x (K f) f)
  let U := A ∪ ⋃ f ∈ {f | L f}, N x (R f) f
  let V := B ∪ ⋃ f ∈ {f | ¬ L f}, N x (R f) f
  refine ⟨U, V, ?_, ?_, subset_union_left, subset_union_left, ?_⟩
  · apply (sys x).isOpen_iff.mpr
    rintro z (h | h)
    · cases z with
      | pair n q => exact ⟨0, singleton_subset_iff.mpr (Or.inl h)⟩
      | line f =>
        have hl : L f := (hh f).resolve_left fun e ↦ e (line_mem f _) h
        exact ⟨R f, fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨f, hl, h⟩)⟩
    obtain ⟨f, hf, hz⟩ := mem_iUnion₂.mp h
    obtain ⟨n, hn⟩ := (sys x).nbhd (R f) (line f) z hz
    exact ⟨n, (subset_iUnion₂_of_subset f hf hn).trans subset_union_right⟩
  · apply (sys x).isOpen_iff.mpr
    rintro z (h | h)
    · cases z with
      | pair n q => exact ⟨0, singleton_subset_iff.mpr (Or.inl h)⟩
      | line f =>
        have hl : ¬L f := fun e ↦ e (line_mem _ _) h
        exact ⟨R f, fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨f, hl, h⟩)⟩
    obtain ⟨f, hf, hz⟩ := mem_iUnion₂.mp h
    obtain ⟨n, hn⟩ := (sys x).nbhd (R f) (line f) z hz
    exact ⟨n, (subset_iUnion₂_of_subset f hf hn).trans subset_union_right⟩
  refine disjoint_left.mpr ?_
  rintro z (h₁ | h₁) (h₂ | h₂)
  · exact disjoint_left.mp hd h₁ h₂
  · obtain ⟨f, hf, hz⟩ := mem_iUnion₂.mp h₂
    exact (hh f).resolve_right hf ((sys x).anti _ (hr f).le hz) h₁
  · obtain ⟨f, hf, hz⟩ := mem_iUnion₂.mp h₁
    exact hf ((sys x).anti _ (hr f).le hz) h₂
  obtain ⟨f, hf, hf'⟩ := mem_iUnion₂.mp h₁
  obtain ⟨g, hg, hg'⟩ := mem_iUnion₂.mp h₂
  exact hg ((he f g ⟨z, hf', hg'⟩).2 hf)

private theorem paraLindelof : IsParaLindelof (Point x) := by
  classical
  intro 𝒰 ho hcov
  let P (S : Set (Point x)) := ∃ U ∈ 𝒰, S ⊆ U
  have h (f : Seq) : ∃ n, P (N x n f) := by
    obtain ⟨U, hu, hf⟩ := hcov.ge (mem_univ (line f))
    obtain ⟨n, hn⟩ := (sys x).isOpen_iff.mp (ho U hu) _ hf
    exact ⟨n, U, hu, hn⟩
  obtain ⟨K, R, hr, hh, he⟩ := partition hMA hCH hx P P h
  let E f := N x (K f) f
  let T (S : Set (Point x)) := ⋃ g ∈ {g | E g = S}, N x (R g) g
  let L := ⋃ f, N x (R f) f
  have ht (S) : T S ⊆ S := by
    intro z hz
    obtain ⟨g, h, hg⟩ := mem_iUnion₂.mp hz
    exact (show E g = S from h) ▸ ((sys x).anti (line g) (hr g).le hg)
  let 𝒱 := range (fun f ↦ T (E f)) ∪ (fun z ↦ {z}) '' Lᶜ
  have hor (z : Point x) : ∃ U ∈ 𝒱, z ∈ U := by
    by_cases hz : z ∈ L
    · obtain ⟨f, hf⟩ := mem_iUnion.mp hz
      exact ⟨T (E f), Or.inl (mem_range_self f), mem_iUnion₂.mpr ⟨f, rfl, hf⟩⟩
    exact ⟨{z}, Or.inr ⟨z, hz, rfl⟩, rfl⟩
  refine ⟨𝒱, Subtype.val, ?_, ?_, eq_univ_of_forall fun z ↦ ?_⟩
  · intro z
    suffices ∃ W, IsOpen W ∧ z ∈ W ∧ {S ∈ 𝒱 | (W ∩ S).Nonempty}.Countable by
      obtain ⟨W, hw, hz, hc⟩ := this
      refine ⟨W, hw, hz, (hc.preimage (f := fun i : 𝒱 ↦ i.val) Subtype.val_injective).mono ?_⟩
      exact fun i hi ↦ ⟨i.property, hi⟩
    cases z with
    | pair n q =>
      refine ⟨{pair n q}, isOpen_pair _ _, rfl, ?_⟩
      have hc := countable_iUnion fun k ↦ count_upper (x := x) k n q
      refine ((hc.image T).insert {pair n q}).mono ?_
      rintro S ⟨h, _, rfl, hz⟩
      rcases h with ⟨f, rfl⟩ | ⟨z, -, rfl⟩
      · exact Or.inr ⟨E f, mem_iUnion.mpr ⟨K f, Or.inl (mem_range_self f), ht _ hz⟩, rfl⟩
      obtain rfl : (pair n q : Point x) = z := hz
      exact Or.inl rfl
    | line f =>
      refine ⟨N x (R f) f, (sys x).isOpen _ _, line_mem _ _,
        ((count_lower (x := x) (K f) f).image T).mono ?_⟩
      rintro S ⟨h, z, hz, hz'⟩
      rcases h with ⟨g, rfl⟩ | ⟨w, hw, rfl⟩
      · obtain ⟨a, ha, hza⟩ := mem_iUnion₂.mp hz'
        have hk := (he f a ⟨z, hz, hza⟩).1
        have hmem : E a ∈ layer x (K f) := hk.symm ▸ Or.inl (mem_range_self a)
        refine ⟨E a, ⟨hmem, z, (sys x).anti _ (hr f) hz,
          (sys x).anti _ (hr a).le hza⟩, congrArg T ha⟩
      obtain rfl : z = w := hz'
      exact (hw (mem_iUnion.mpr ⟨f, hz⟩)).elim
  · rintro ⟨S, ⟨f, rfl⟩ | ⟨z, hz, rfl⟩⟩
    · obtain ⟨U, hu, hs⟩ := hh f
      exact ⟨isOpen_iUnion fun g ↦ isOpen_iUnion fun _ ↦ (sys x).isOpen _ _,
        U, hu, (ht _).trans hs⟩
    obtain ⟨U, hu, hzU⟩ := hcov.ge (mem_univ z)
    refine ⟨?_, U, hu, singleton_subset_iff.mpr hzU⟩
    cases z with
    | line f => exact (hz (mem_iUnion.mpr ⟨f, line_mem f _⟩)).elim
    | pair n q => exact isOpen_pair _ _
  obtain ⟨U, hu, hz⟩ := hor z
  exact mem_iUnion.mpr ⟨⟨U, hu⟩, hz⟩

omit hMA hCH hx

private theorem example_space (h : SuslinLine.ExistsBinarySouslinTree ∧
    SetTheory.MartinsAxiomSigmaCentredFull ∧ ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      NormalSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧ IsMooreSpace X ∧
      IsParaLindelof X ∧ PearlTopologyProceedings2.HasSigmaLocallyCountableBase X ∧
      ¬ ParacompactSpace X ∧ ¬ MetrizableSpace X := by
  obtain ⟨x, hx⟩ := exists_points
  have hn := normal h.2.1 h.2.2.1 hx
  refine ⟨Point x, inferInstance, hn, inferInstance, inferInstance, moore,
    paraLindelof h.2.1 h.2.2.1 hx, sigmaBase, not_para, ?_⟩
  intro hm
  let := metrizableSpaceMetric (Point x)
  exact not_para (x := x) inferInstance

/-- A para-Lindelöf space with a σ-locally countable base need not be metrizable in Model 7a. -/
public theorem not_op2240 (h : SuslinLine.ExistsBinarySouslinTree ∧
    SetTheory.MartinsAxiomSigmaCentredFull ∧ ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ PearlTopologyProceedings2.NyikosSurveyParaLindelofSigmaLocallyCountableBaseMetrizable := by
  obtain ⟨X, t, _, ht, -, hm, hp, hb, -, hnm⟩ := example_space h
  exact fun he ↦ hnm (he X hm.1 ht hp hb)

/-- A regular first-countable para-Lindelöf non-paracompact space in Model 7a. -/
public theorem op2565 (h : SuslinLine.ExistsBinarySouslinTree ∧
    SetTheory.MartinsAxiomSigmaCentredFull ∧ ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    Opit1SetTheoretic.TallZfcFirstCountableParaLindelofRegularNonParacompact := by
  obtain ⟨X, t, -, ht, hc, hm, hp, -, hn, -⟩ := example_space h
  exact ⟨X, t, hm.1, ht, hc, hp, hn⟩

/-- The first-countable example is normal. -/
public theorem op2967 (h : SuslinLine.ExistsBinarySouslinTree ∧
    SetTheory.MartinsAxiomSigmaCentredFull ∧ ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    Opit1SetTheoretic.TallZfcFirstCountableParaLindelofNormalNonParacompact := by
  obtain ⟨X, t, hN, ht, hc, -, hp, -, hn, -⟩ := example_space h
  exact ⟨X, t, hN, ht, hc, hp, hn⟩

/-- Model 7a gives a normal para-Lindelöf nonmetrizable Moore space directly. -/
public theorem op2973 (h : SuslinLine.ExistsBinarySouslinTree ∧
    SetTheory.MartinsAxiomSigmaCentredFull ∧ ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    Opit1SetTheoretic.WatsonNormalMooreImpliesParaLindelofNormalMoore := by
  obtain ⟨X, t, hN, -, -, hm, hp, -, -, hnm⟩ := example_space h
  exact fun _ ↦ ⟨X, t, hm, hN, hp, hnm⟩

end TopologyByExample.OpenProblems.Resolved.LinkedMoore
