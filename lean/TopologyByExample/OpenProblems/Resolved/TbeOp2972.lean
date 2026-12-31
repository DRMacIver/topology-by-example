/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import Mathlib.Topology.ClopenBox
public import TopologyByExample.Forcing.Certificates.Sentence
import Mathlib.Topology.InductiveDimension.Classes
import TopologyByExample.Theorems.TinyBundle071
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Submodels.HTheta
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Cardinals.Alephs
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Iteration.CS.Successor
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# Coloured edges between compact fibres

Put a copy of Cantor space over each vertex. Isolated points, indexed by ordered pairs
of vertices, have a height and a Cantor colour. At a point of a fibre the basic open sets
consist of a clopen window and incident edges of sufficiently large height whose colour
lies in the window. We give combinatorial hypotheses ensuring normality and collectionwise
Hausdorffness while the compact fibres cannot be separated. This answers the
consistency question in Watson's Problem 35.

The forcing adapts the finite conditions of `TbeOp0380`. For each name for a table
of natural numbers, select one column per vertex. The selected values agree across
sufficiently high edges, and the bit of the edge colour at the source column is
one exactly when the common value is zero. Constant rows therefore separate arbitrary
vertex labels. Binary tables give windows for separating discrete sets of points.

To add a high edge the bit requirements at the source must be compatible. Over GCH
one can provide a vertex outside each countable elementary submodel where the
columns of all names in that submodel are distinct. Code the names by subsets of
ω₁, restrict those codes to the height of the submodel and number the distinct
restrictions. A vertex codes these instructions, with an extra coordinate to
guarantee a choice outside the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2972

private abbrev C := ℕ → Bool

variable {I : Type}

private inductive X (d : I → I → ℕ) (c : I → I → C) where
  | pt (i : I) (u : C)
  | edge (i j : I)

variable {d : I → I → ℕ} {c : I → I → C}

private def tube (i : I) (k : ℕ) (V : Clopens C) : Set (X d c) :=
  {x | match x with
  | .pt j v => j = i ∧ v ∈ V
  | .edge a b => (a = i ∨ b = i) ∧ k ≤ d a b ∧ c a b ∈ V}

private instance : TopologicalSpace (X d c) where
  IsOpen U := ∀ i u, X.pt i u ∈ U → ∃ k V, u ∈ V ∧ tube i k V ⊆ U
  isOpen_univ := fun i _ _ ↦ ⟨0, ⊤, trivial, subset_univ _⟩
  isOpen_inter U W hU hW := by
    intro i u hu
    obtain ⟨k, V, hV, ht⟩ := hU i u hu.1
    obtain ⟨l, Z, hZ, hs⟩ := hW i u hu.2
    refine ⟨max k l, V ⊓ Z, ⟨hV, hZ⟩, ?_⟩
    rintro (⟨j, v⟩ | ⟨a, b⟩) h
    · exact ⟨ht ⟨h.1, h.2.1⟩, hs ⟨h.1, h.2.2⟩⟩
    · exact ⟨ht ⟨h.1, (max_le_iff.mp h.2.1).1, h.2.2.1⟩,
        hs ⟨h.1, (max_le_iff.mp h.2.1).2, h.2.2.2⟩⟩
  isOpen_sUnion S hS := by
    rintro i u ⟨U, hU, hu⟩
    obtain ⟨k, V, hv, ht⟩ := hS U hU i u hu
    exact ⟨k, V, hv, ht.trans (subset_sUnion_of_mem hU)⟩

private theorem tube_open (i : I) (k : ℕ) (V : Clopens C) :
    IsOpen (tube i k V : Set (X d c)) := by
  rintro j u ⟨rfl, hu⟩
  exact ⟨k, V, hu, Subset.rfl⟩

private theorem edge_open (i j : I) : IsOpen ({X.edge i j} : Set (X d c)) := by
  rintro _ _ ⟨⟩

private theorem inside {U : Set (X d c)} (hU : IsOpen U) {i : I} {u : C} (h : X.pt i u ∈ U) :
    ∃ (k : ℕ) (V : Clopens C), u ∈ V ∧ tube i k V ⊆ U :=
  hU i u h

private instance : Countable (Clopens C) :=
  Clopens.countable_iff_secondCountable.mpr inferInstance

private instance : FirstCountableTopology (X d c) := by
  constructor
  rintro (⟨i, u⟩ | ⟨i, j⟩)
  · have hb : (𝓝 (X.pt i u : X d c)).HasBasis
        (fun p : ℕ × Clopens C ↦ u ∈ p.2) (fun p ↦ tube i p.1 p.2) := by
      refine ⟨fun {U} ↦ ⟨fun h ↦ ?_, ?_⟩⟩
      · obtain ⟨V, hVU, hV, hu⟩ := mem_nhds_iff.mp h
        obtain ⟨k, W, hw, ht⟩ := inside hV hu
        exact ⟨(k, W), hw, ht.trans hVU⟩
      · rintro ⟨⟨k, V⟩, hu, ht⟩
        exact mem_of_superset ((tube_open i k V).mem_nhds ⟨rfl, hu⟩) ht
    exact hb.isCountablyGenerated
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (edge_open i j)]
    infer_instance

private instance : T1Space (X d c) := by
  constructor
  intro x
  rw [← isOpen_compl_iff]
  intro i u hu
  cases x with
  | edge a b =>
    refine ⟨d a b + 1, ⊤, trivial, fun y hy he ↦ ?_⟩
    obtain rfl : y = X.edge a b := he
    exact Nat.not_succ_le_self _ hy.2.1
  | pt j v =>
    by_cases hij : i = j
    · subst j
      have huv : u ≠ v := fun e ↦ hu (congrArg (X.pt i) e)
      obtain ⟨V, hV, hv, hs⟩ := isTopologicalBasis_isClopen.mem_nhds_iff.mp
        (isClosed_singleton.isOpen_compl.mem_nhds huv)
      refine ⟨0, ⟨V, hV⟩, hv, fun y hy he ↦ ?_⟩
      obtain rfl : y = X.pt i v := he
      exact hs hy.2 rfl
    · refine ⟨0, ⊤, trivial, fun y hy he ↦ ?_⟩
      obtain rfl : y = X.pt j v := he
      exact hij hy.1.symm

private theorem continuous_pt (i : I) : Continuous (X.pt i : C → X d c) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_forall_mem_open.mpr fun u hu ↦ ?_
  obtain ⟨k, V, hv, ht⟩ := inside hU hu
  exact ⟨V, fun v h ↦ ht ⟨rfl, h⟩, V.isClopen'.2, hv⟩

private theorem discrete_fibres :
    IsDiscreteFamily (fun i ↦ range (X.pt i : C → X d c)) := by
  rintro (⟨i, u⟩ | ⟨a, b⟩)
  · refine ⟨tube i 0 ⊤, tube_open _ _ _, ⟨rfl, trivial⟩, ?_⟩
    rintro j k ⟨_, hj, v, rfl⟩ ⟨_, hk, w, rfl⟩
    exact hj.1.trans hk.1.symm
  · refine ⟨_, edge_open a b, rfl, ?_⟩
    rintro i j ⟨_, rfl, u, he⟩
    cases he

private theorem uniform {i : I} {U : Set (X d c)} (hU : IsOpen U)
    (hs : range (X.pt i) ⊆ U) :
    ∃ k, ∀ a b, (a = i ∨ b = i) → k ≤ d a b → X.edge a b ∈ U := by
  choose k V hv ht using fun u ↦ inside hU (hs (mem_range_self u))
  obtain ⟨s, h⟩ := isCompact_univ.elim_finite_subcover (fun u ↦ (V u : Set C))
    (fun u ↦ (V u).isClopen'.2) (fun u _ ↦ mem_iUnion.mpr ⟨u, hv u⟩)
  refine ⟨s.sup k, fun a b hab hd ↦ ?_⟩
  obtain ⟨u, hu, huc⟩ := mem_iUnion₂.mp (h (mem_univ (c a b)))
  exact ht u ⟨hab, (Finset.le_sup hu).trans hd, huc⟩

private theorem endpoint {i j a b : I} (hi : a = i ∨ b = i) (hj : a = j ∨ b = j)
    (hne : i ≠ j) : (a = i ∧ b = j) ∨ (a = j ∧ b = i) := by
  rcases hi with rfl | rfl <;> rcases hj with rfl | rfl <;> simp_all

private theorem normal
    (hr : ∀ f : I → Clopens C, ∃ m : I → ℕ, ∀ a b, m a ≤ d a b → m b ≤ d a b → f a = f b) :
    NormalSpace (X d c) := by
  refine ⟨fun A B hA hB hd ↦ ?_⟩
  have hex i : ∃ V : Set C, IsClopen V ∧ X.pt i ⁻¹' A ⊆ V ∧ V ⊆ (X.pt i ⁻¹' B)ᶜ :=
    exists_clopen_of_closed_subset_open (hA.preimage (continuous_pt i))
      (hB.preimage (continuous_pt i)).isOpen_compl fun _ h k ↦ disjoint_left.mp hd h k
  choose V hv ha hb using hex
  let W : I → Clopens C := fun i ↦ ⟨V i, hv i⟩
  obtain ⟨m, hm⟩ := hr W
  let P : Set (X d c) := ⋃ i, tube i (m i) (W i)
  have hp : IsOpen P := isOpen_iUnion fun _ ↦ tube_open _ _ _
  have point (i : I) (u : C) : X.pt i u ∈ P ↔ u ∈ W i := by
    refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.mpr ⟨i, rfl, h⟩⟩
    obtain ⟨j, rfl, hu⟩ := mem_iUnion.mp h
    exact hu
  have hpc : IsOpen Pᶜ := by
    intro i u hu
    refine ⟨m i, (W i)ᶜ, fun h ↦ hu ((point i u).mpr h), ?_⟩
    rintro (⟨j, v⟩ | ⟨a, b⟩) hx hy
    · obtain ⟨rfl, hv⟩ := hx
      exact hv ((point j v).mp hy)
    · obtain ⟨j, hj, hk, hc⟩ := mem_iUnion.mp hy
      have he : W j = W i := by
        by_cases h : i = j
        · rw [h]
        rcases endpoint hx.1 hj h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact (hm _ _ hx.2.1 hk).symm
        · exact hm _ _ hk hx.2.1
      exact hx.2.2 (he ▸ hc)
  have hac : IsOpen (A ∩ Pᶜ) := by
    intro i u hu
    exact (hu.2 ((point i u).mpr (ha i hu.1))).elim
  have hbc : IsOpen (B ∩ P) := by
    intro i u hu
    exact (hb i ((point i u).mp hu.2) hu.1).elim
  refine ⟨P \ B ∪ A ∩ Pᶜ, Pᶜ \ A ∪ B ∩ P, (hp.sdiff hB).union hac,
    (hpc.sdiff hA).union hbc, fun x hx ↦ ?_, fun x hx ↦ ?_, disjoint_left.mpr ?_⟩
  · by_cases h : x ∈ P
    · exact .inl ⟨h, disjoint_left.mp hd hx⟩
    · exact .inr ⟨hx, h⟩
  · by_cases h : x ∈ P
    · exact .inr ⟨hx, h⟩
    · exact .inl ⟨h, disjoint_right.mp hd hx⟩
  · rintro x (h | h) (k | k)
    exacts [k.1 h.1, h.2 k.1, k.2 h.1, h.2 k.2]

open FirstCountableCwh CompactHausdorff

private theorem cwh [NormalSpace (X d c)]
    (hs : ∀ y : I → C, ∃ (k : I → ℕ) (W : I → Clopens C), (∀ i, y i ∈ W i) ∧
      ∀ a b, a ≠ b → k a ≤ d a b → k b ≤ d a b → c a b ∉ W a) :
    IsCollectionwiseHausdorff (X d c) := by
  classical
  intro D hD hdis
  have hex (i : I) (u : C) : ∃ V : Clopens C, u ∈ V ∧
      ∀ v ∈ V, X.pt i v ∈ D → X.pt i u ∈ D → v = u := by
    obtain ⟨U, hU, hu, hsub⟩ := exists_isOpen_inter_subsingleton hD hdis (X.pt i u)
    obtain ⟨k, V, hv, ht⟩ := inside hU hu
    refine ⟨V, hv, fun v h h' h'' ↦ ?_⟩
    have he : X.pt i v = X.pt i u := hsub ⟨ht (a := X.pt i v) ⟨rfl, h⟩, h'⟩ ⟨hu, h''⟩
    exact (X.pt.inj he).2
  choose V hv hV using hex
  let y (Z : Clopens C) (i : I) : C :=
    if h : ∃ u, X.pt i u ∈ D ∧ V i u = Z then h.choose else default
  have hy i u (hu : X.pt i u ∈ D) : y (V i u) i = u := by
    have h : ∃ v, X.pt i v ∈ D ∧ V i v = V i u := ⟨u, hu, rfl⟩
    dsimp only [y]
    rw [dite_eq_left h]
    have hmem := hv i h.choose
    rw [h.choose_spec.2] at hmem
    exact hV i u _ hmem h.choose_spec.1 hu
  choose k W hw hW using fun Z ↦ hs (y Z)
  let L := Option (Clopens C)
  let tag : X d c → L
    | .pt i u => some (V i u)
    | .edge _ _ => none
  let E (z : L) := {x ∈ D | tag x = z}
  have he : ∀ z, E z ⊆ D := fun _ _ h ↦ h.1
  have hp : Pairwise fun z w ↦ Disjoint (E z) (E w) :=
    fun _ _ h ↦ disjoint_left.mpr fun _ hx hy ↦ h (hx.2.symm.trans hy.2)
  obtain ⟨O, ho, hsub, hd⟩ := normal_cwnClosed_countable
    (Cardinal.mk_le_aleph0_iff.mpr (by infer_instance : Countable L))
    (fun z ↦ isClosed_of_subset_of_isDiscrete hD hdis (he z))
    (discrete_family_of_subset hD hdis he hp)
  let U : X d c → Set (X d c)
    | .pt i u => tube i (k (V i u) i) (W (V i u) i)
    | .edge a b => {X.edge a b}
  refine ⟨fun x ↦ U x.val ∩ O (tag x.val), ?_, ?_⟩
  · rintro ⟨x, hx⟩
    refine ⟨IsOpen.inter ?_ (ho _), ?_, hsub _ ⟨hx, rfl⟩⟩
    · cases x
      · exact tube_open _ _ _
      · exact edge_open _ _
    · cases x with
      | edge => exact rfl
      | pt i u =>
        have h := hw (V i u) i
        rw [hy i u hx] at h
        exact ⟨rfl, h⟩
  · rintro ⟨x, hx⟩ ⟨z, hz⟩ hne
    refine disjoint_left.mpr fun t ht ht' ↦ ?_
    have htag : tag x = tag z := by
      by_contra h
      exact disjoint_left.mp (hd h) ht.2 ht'.2
    cases x <;> cases z
    case edge.edge => exact hne (Subtype.ext (ht.1.symm.trans ht'.1))
    case pt.edge | edge.pt => cases htag
    case pt.pt i u j v =>
      have h₁ := Option.some.inj htag
      have hij : i ≠ j := by
        rintro rfl
        have huv : u = v := (hy i u hx).symm.trans (h₁ ▸ hy i v hz)
        exact hne (Subtype.ext (congrArg (X.pt i) huv))
      have hvv : t ∈ tube j (k (V i u) j) (W (V i u) j) := by rw [h₁]; exact ht'.1
      cases t with
      | pt l w => exact hij (ht.1.1.symm.trans ht'.1.1)
      | edge a b =>
        rcases endpoint ht.1.1 ht'.1.1 hij with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact hW _ _ _ hij ht.1.2.1 hvv.2.1 ht.1.2.2
        · exact hW _ _ _ hij.symm hvv.2.1 ht.1.2.1 hvv.2.2

/-- A coloured graph suffices for Watson's example. Every choice of vertex thresholds must
leave an edge above both thresholds. Countably many vertex labels can be made constant on
such edges by a suitable choice of thresholds. For any choice of a Cantor point at each
vertex, clopen neighbourhoods can be chosen so that source neighbourhoods miss the colour
of any sufficiently high directed edge. -/
public theorem of_coloured_edges {d : I → I → ℕ} {c : I → I → ℕ → Bool}
    (hd : ∀ m : I → ℕ, ∃ a b, a ≠ b ∧ m a ≤ d a b ∧ m b ≤ d a b)
    (hr : ∀ f : I → ℕ, ∃ m : I → ℕ, ∀ a b, m a ≤ d a b → m b ≤ d a b → f a = f b)
    (hs : ∀ y : I → ℕ → Bool, ∃ (k : I → ℕ) (W : I → Clopens (ℕ → Bool)), (∀ i, y i ∈ W i) ∧
      ∀ a b, a ≠ b → k a ≤ d a b → k b ≤ d a b → c a b ∉ W a) :
    Opit1SetTheoretic.WatsonNormalFcCwhNotCwnCompact := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Clopens C)
  let : NormalSpace (X d c) := normal fun f ↦ by
    obtain ⟨m, hm⟩ := hr (e ∘ f)
    exact ⟨m, fun a b ha hb ↦ he (hm a b ha hb)⟩
  refine ⟨X d c, inferInstance, inferInstance, inferInstance, inferInstance, cwh hs,
    I, fun i ↦ range (X.pt i), fun i ↦ isCompact_range (continuous_pt i), discrete_fibres, ?_⟩
  rintro ⟨U, hU, hu⟩
  choose m hm using fun i ↦ uniform (hU i).1 (hU i).2
  obtain ⟨a, b, hab, ha, hb⟩ := hd m
  exact disjoint_left.mp (hu hab) (hm a a b (.inl rfl) ha) (hm b a b (.inr rfl) hb)

noncomputable section

open Forcing Forcing.TransitiveModel

private abbrev Z := ZFSet.{0}
local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

private def TableIn (M : Set Z) [TransitiveModel M] : Prop :=
  ∃ q ∈ M, ∃ L ∈ funsIn M (×ₛ (aleph1In M) (aleph1In M)) Ω,
    (∀ m ∈ funsIn M (aleph1In M) Ω, ∃ x ∈ aleph1In M, ∃ y ∈ aleph1In M,
      x ≠ y ∧ apply m x ∈ apply L (P₂ x y) ∧ apply m y ∈ apply L (P₂ x y)) ∧
    ∀ f ∈ funsIn M (×ₛ (aleph1In M) Ω) Ω,
      ∃ s ∈ funsIn M (aleph1In M) Ω, ∃ k ∈ funsIn M (aleph1In M) Ω,
        ∀ x ∈ aleph1In M, ∀ y ∈ aleph1In M,
          apply k x ∈ apply L (P₂ x y) → apply k y ∈ apply L (P₂ x y) →
          apply f (P₂ x (apply s x)) = apply f (P₂ y (apply s y)) ∧
          (apply s x ∈ apply q (apply L (P₂ x y)) ↔ apply f (P₂ x (apply s x)) = ∅)

private theorem sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ TableIn M) := by
  unfold TableIn
  zf_sentence

/-- A labelled graph with unavoidable high edges and a coordinate choice for each table. -/
public def Hypothesis := TableIn univ

/-- The graph yields the first countable example by using its labels as Cantor colours. -/
public theorem proved (h : Hypothesis) : Opit1SetTheoretic.WatsonNormalFcCwhNotCwnCompact := by
  classical
  obtain ⟨q, -, L, hL, high, split⟩ := h
  obtain ⟨V, ⟨v⟩⟩ := UniverseCode.exists_type (aleph1In univ)
  let w := UniverseCode.nat
  obtain ⟨l, rfl⟩ := (((v.pairs v).maps w).mem_iff L).mp hL
  let d (x y : V) := l (x,y)
  let c (x y : V) (i : ℕ) := decide (zfNat i ∈ apply q (zfNat (d x y)))
  have eq (x y) : apply (((v.pairs v).maps w).enc l) (P₂ (v.enc x) (v.enc y)) =
      zfNat (d x y) := (v.pairs v).apply_graph w l (x,y)
  have sep (f : V × ℕ → ℕ) : ∃ s k : V → ℕ, ∀ x y, k x ≤ d x y → k y ≤ d x y →
      f (x, s x) = f (y, s y) ∧ (c x y (s x) = true ↔ f (x, s x) = 0) := by
    obtain ⟨S, hS, K, hK, he⟩ := split _ (((v.pairs w).maps w).mem f)
    obtain ⟨s, rfl⟩ := ((v.maps w).mem_iff S).mp hS
    obtain ⟨k, rfl⟩ := ((v.maps w).mem_iff K).mp hK
    refine ⟨s, fun x ↦ k x + 1, fun x y hx hy ↦ ?_⟩
    have a := he _ (v.mem x) _ (v.mem y)
    have hk (x) : apply ((v.maps w).enc k) (v.enc x) = zfNat (k x) := v.apply_graph w k x
    have hs (x) : apply ((v.maps w).enc s) (v.enc x) = zfNat (s x) := v.apply_graph w s x
    have hf (x) : apply (((v.pairs w).maps w).enc f) (P₂ (v.enc x) (zfNat (s x))) =
        zfNat (f (x,s x)) := (v.pairs w).apply_graph w f (x,s x)
    rw [hk, hk, eq, hs, hs, hf, hf] at a
    obtain ⟨a₁, a₂⟩ := a (zfNat_mem_iff.mpr hx) (zfNat_mem_iff.mpr hy)
    exact ⟨zfNat_injective a₁, decide_eq_true_iff.trans (a₂.trans
      (show zfNat (f (x,s x)) = zfNat 0 ↔ _ from zfNat_injective.eq_iff))⟩
  apply of_coloured_edges (d := d) (c := c)
  · intro m
    obtain ⟨a, ha, b, hb, ne, hx, hy⟩ := high _ ((v.maps w).mem m)
    obtain ⟨x,rfl⟩ := (v.mem_iff a).mp ha
    obtain ⟨y,rfl⟩ := (v.mem_iff b).mp hb
    have hm (x) : apply ((v.maps w).enc m) (v.enc x) = zfNat (m x) := v.apply_graph w m x
    rw [hm,eq,zfNat_mem_iff] at hx hy
    exact ⟨x,y,fun e ↦ ne (congrArg v.enc e),hx.le,hy.le⟩
  · intro f
    obtain ⟨s,k,hk⟩ := sep fun z ↦ f z.1
    exact ⟨k,fun x y hx hy ↦ (hk x y hx hy).1⟩
  intro y
  obtain ⟨s,k,hk⟩ := sep fun z ↦ if y z.1 z.2 then 1 else 0
  let W (a : V) : Clopens C :=
    ⟨{u | u (s a) = y a (s a)}, (isClopen_discrete ({y a (s a)} : Set Bool)).preimage
      (continuous_apply (s a))⟩
  refine ⟨k,W,fun _ ↦ rfl,fun a b _ ha hb h ↦ ?_⟩
  have e := (hk a b ha hb).2
  change c a b (s a) = y a (s a) at h
  rw [h] at e
  cases he : y a (s a) <;> simp [he] at e

namespace Ground

open FarRelationRows (snd snd_pair)
open PPointLimit

variable {M : Set Z} [TransitiveModel M] {p q u v t x y z a b c d n k S T : Z}

private abbrev H (M : Set Z) [TransitiveModel M] := PartitionForcing.Small M

private theorem hm : H M ∈ M := PartitionForcing.small_mem
private theorem hp (ha : a ∈ H M) (hb : b ∈ H M) : P₂ a b ∈ H M :=
  PartitionForcing.small_pair ha hb
private theorem hv (h : x ∈ aleph1In M) : x ∈ H M :=
  ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In h)
private theorem hn (h : n ∈ Ω) : n ∈ H M := hv (omega_subset_aleph1In h)

private theorem model_apply {θ K A B : Z} (h : Model M θ K) (hf : p ∈ K) (hx : x ∈ K)
    (hff : ZFSet.IsFunc A B p) (ha : x ∈ A) : apply p x ∈ K :=
  elemSubmodel_apply_mem h.mem h.regular h.elem.2.2 hf hx (isFunction_of_isFunc hff)
    (by rw [dom_eq_of_isFunc hff]; exact ha)

/-- Each countable submodel has an exterior vertex with distinct bit positions
for all the tags of the submodel. -/
private structure Positions (M : Set Z) [TransitiveModel M] where
  s : Z
  mem : s ∈ M
  fn : ZFSet.IsFunc (×ₛ (H M) (aleph1In M)) Ω s
  e : Z
  em : e ∈ M
  fresh : ∀ {θ K}, Model M θ K → e ∈ K → ∃ x ∈ aleph1In M, x ∉ K ∧
    ∀ t ∈ K, t ∈ H M → ∀ u ∈ K, u ∈ H M →
      apply s (P₂ t x) = apply s (P₂ u x) → t = u

private theorem positions (gch : GCHIn M) : Nonempty (Positions M) := by
  let W := aleph1In M
  let C := cntSubsetsIn M W
  let B := ×ₛ C Ω
  let D := cntSubsetsIn M B
  let A := ×ₛ (×ₛ C D) W
  have hw : W ∈ M := aleph1In_mem
  have hc : C ∈ M := cntSubsetsIn_mem hw
  have hb : B ∈ M := prod_mem hc omega_mem
  have hd : D ∈ M := cntSubsetsIn_mem hb
  have ha : A ∈ M := prod_mem (prod_mem hc hd) hw
  obtain ⟨e,he,hei⟩ := hasInjectionIn_trans hm aleph2In_mem (powersetIn_mem hw)
    (PartitionForcing.small_card gch) (hasInjectionIn_cardSuccIn_powersetIn hw)
  have sc : HasInjectionIn M C W := hasInjectionIn_cntSubsetsIn_of_gch_regular gch hw
    isRegularCardinalIn_aleph1In omega_mem_aleph1In hw (hasInjectionIn_refl hw)
  have sd : HasInjectionIn M D W := hasInjectionIn_cntSubsetsIn_of_gch_regular gch hw
    isRegularCardinalIn_aleph1In omega_mem_aleph1In hb
    (size_product 1 hc omega_mem sc (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  obtain ⟨j,hj,hji⟩ := size_product 1 (prod_mem hc hd) hw (size_product 1 hc hd sc sd)
    (hasInjectionIn_refl hw)
  let val (t d g : Z) := apply g (apply e t ∩ d)
  let R (a n : Z) := ∀ t ∈ H M, ∀ x ∈ W, a = P₂ t x → ∀ d ∈ C, ∀ g ∈ D, ∀ b ∈ W,
    apply j (P₂ (P₂ d g) b) = x → val t d g ∈ Ω → n = val t d g
  have hH := hm (M := M)
  have key {d g b} (hd : d ∈ C) (hg : g ∈ D) (hb : b ∈ W) : P₂ (P₂ d g) b ∈ A :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd,hg⟩,hb⟩
  obtain ⟨s,hs,hsf,hv⟩ := exists_selector_of_definable (prod_mem hH hw) omega_mem
    (P := R) (by unfold R val; zfdef) fun a ha ↦ by
      obtain ⟨t,ht,x,hx,rfl⟩ := ZFSet.mem_prod.mp ha
      by_cases h : ∃ d ∈ C, ∃ g ∈ D, ∃ b ∈ W, apply j (P₂ (P₂ d g) b) = x ∧ val t d g ∈ Ω
      · obtain ⟨d,hdd,g,hgg,b,hbb,eq,hv⟩ := h
        refine ⟨_,hv,fun u _ y _ eq' d' hd' g' hg' b' hb' he _ ↦ ?_⟩
        obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp eq'
        obtain ⟨r,-⟩ := ZFSet.pair_inj.mp (hji.apply_inj (key hdd hgg hbb) (key hd' hg' hb')
          (eq.trans he.symm))
        obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp r
        rfl
      refine ⟨_,ZFSet.omega_zero,fun u _ y _ eq d hd g hg b hb he hn ↦ ?_⟩
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp eq
      exact (h ⟨d,hd,g,hg,b,hb,he,hn⟩).elim
  refine ⟨s,hs,hsf,e,he,?_⟩
  intro θ K hK hek
  let d := K ∩ W
  let T := K ∩ H M
  have hkm := hK.elem.1
  have hkc := hK.elem.2.1
  have htm : T ∈ M := inter_mem hkm hH
  have htc : IsCountableIn M T := isCountableIn_of_subset htm hkm
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hkc
  have hdm : d ∈ M := inter_mem hkm hw
  have hdc : IsCountableIn M d := isCountableIn_of_subset hdm hkm
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hkc
  have hdd : d ∈ C := (mem_cntSubsetsIn hw).mpr
    ⟨hdm,fun _ h ↦ (ZFSet.mem_inter.mp h).2,hdc⟩
  obtain ⟨f,hf,hfi⟩ := htc
  let tr (t : Z) := apply e t ∩ d
  have ein {t} (ht : t ∈ T) := apply_mem_codomain hei.1 (ZFSet.mem_inter.mp ht).2
  have htK {t} (ht : t ∈ T) := model_apply hK hek (ZFSet.mem_inter.mp ht).1 hei.1
    (ZFSet.mem_inter.mp ht).2
  have ti {t u} (ht : t ∈ T) (hu : u ∈ T) (eq : tr t = tr u) : t = u := by
    refine hei.apply_inj (ZFSet.mem_inter.mp ht).2 (ZFSet.mem_inter.mp hu).2
      (hK.eq_of_forall_mem_iff (htK ht) (htK hu) fun a h ↦ ?_)
    have aux {t} (ht : t ∈ T) : a ∈ apply e t ↔ a ∈ tr t :=
      ⟨fun g ↦ ZFSet.mem_inter.mpr ⟨g,ZFSet.mem_inter.mpr
        ⟨h,((mem_powersetIn hw).mp (ein ht)).2 g⟩⟩,fun g ↦ (ZFSet.mem_inter.mp g).1⟩
    rw [aux ht,aux hu,eq]
  obtain ⟨r,hr,hrf,hrv⟩ := exists_selector_of_definable htm hb
    (P := fun t a ↦ a = P₂ (tr t) (apply f t)) (by unfold tr; zfdef) fun t ht ↦ by
      have ht' : tr t ∈ M := inter_mem ((mem_powersetIn hw).mp (ein ht)).1 hdm
      have sub : tr t ⊆ d := fun _ h ↦ (ZFSet.mem_inter.mp h).2
      have hc' : tr t ∈ C := (mem_cntSubsetsIn hw).mpr ⟨ht',fun _ h ↦
        (ZFSet.mem_inter.mp (sub h)).2,isCountableIn_of_subset ht' hdm sub hdc⟩
      exact ⟨_,ZFSet.pair_mem_prod.mpr ⟨hc',apply_mem_codomain hfi.1 ht⟩,rfl⟩
  let g := ran r
  have hg : g ∈ D := (mem_cntSubsetsIn hb).mpr ⟨ran_mem hr, by
    intro a h
    obtain ⟨x,hx⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (hrf.1 hx)).2, isCountableIn_ran htm
      ⟨f,hf,hfi⟩ hr hrf⟩
  have rg {a} (ha : a ∈ g) : ∃ t ∈ T, a = P₂ (tr t) (apply f t) := by
    obtain ⟨t,ht⟩ := mem_ran.mp ha
    have ht' := (ZFSet.pair_mem_prod.mp (hrf.1 ht)).1
    exact ⟨_,ht',(apply_eq_of_mem (isFunction_of_isFunc hrf) ht).symm.trans (hrv t ht')⟩
  have gf : IsFunction g := by
    refine ⟨fun a ha ↦ ?_, fun a b c h h' ↦ ?_⟩
    · obtain ⟨_,_,e⟩ := rg ha
      exact ⟨_,_,e⟩
    obtain ⟨t,ht,eq⟩ := rg h
    obtain ⟨u,hu,eq'⟩ := rg h'
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp eq
    obtain ⟨e,e'⟩ := ZFSet.pair_inj.mp eq'
    exact (congrArg _ (ti ht hu e)).trans e'.symm
  obtain ⟨b,hb,hout⟩ : ∃ b ∈ W, apply j (P₂ (P₂ d g) b) ∉ K := by
    by_contra! h
    have hgm := ran_mem hr
    exact not_isCountableIn_aleph1In (hasInjectionIn_trans hw hkm omega_mem
      (hasInjectionIn_of_selector hw hkm (P := fun b a ↦ a = apply j (P₂ (P₂ d g) b))
        (by unfold g; zfdef) (fun _ hb ↦ ⟨_,h _ hb,rfl⟩)
        (fun _ h₁ _ h₂ _ _ e e' ↦ (ZFSet.pair_inj.mp (hji.apply_inj
          (key hdd hg h₁) (key hdd hg h₂) (e.symm.trans e'))).2)) hkc)
  have hx := apply_mem_codomain hji.1 (key hdd hg hb)
  have eval (t) (ht : t ∈ T) : apply s (P₂ t (apply j (P₂ (P₂ d g) b))) = apply f t := by
    have he : val t d g = apply f t := apply_eq_of_mem gf (by
      change P₂ (tr t) (apply f t) ∈ ran r
      rw [← hrv _ ht]
      exact mem_ran.mpr ⟨_,pair_apply_mem_of_isFunc hrf ht⟩)
    have ht' := (ZFSet.mem_inter.mp ht).2
    exact (hv _ (ZFSet.pair_mem_prod.mpr ⟨ht',hx⟩) t ht' _ hx rfl d hdd g hg b hb rfl
      (he ▸ apply_mem_codomain hfi.1 ht : val t d g ∈ Ω)).trans he
  refine ⟨_,hx,hout,fun t ht h u hu h' eq ↦ ?_⟩
  have ht' : t ∈ T := ZFSet.mem_inter.mpr ⟨ht,h⟩
  have hu' : u ∈ T := ZFSet.mem_inter.mpr ⟨hu,h'⟩
  exact hfi.apply_inj ht' hu' ((eval t ht').symm.trans (eq.trans (eval u hu')))

private structure Setup (M : Set Z) [TransitiveModel M] extends Positions M where
  colors : Z
  cm : colors ∈ M
  repeatColor : ∀ A ∈ finSubsetsIn M Ω, ∀ k ∈ Ω, ∃ n ∈ Ω, k ∈ n ∧ apply colors n = A

private theorem setup (gch : GCHIn M) : Nonempty (Setup M) := by
  obtain ⟨s⟩ := positions gch
  let A := finSubsetsIn M Ω
  have ha : A ∈ M := finSubsetsIn_mem omega_mem
  have h : IsCountableIn M A := isCountableIn_finSubsetsIn omega_mem isCountableIn_omega
  obtain ⟨j,hj,hji⟩ := isCountableIn_prod ha omega_mem h isCountableIn_omega
  obtain ⟨f,hf,_,he⟩ := exists_selector_of_definable (omega_mem (M := M)) ha
    (P := fun n a ↦ ∀ b ∈ A, ∀ k ∈ Ω, apply j (P₂ b k) = n → a = b)
    (by zfdef) fun n _ ↦ by
      by_cases e : ∃ b ∈ A, ∃ k ∈ Ω, apply j (P₂ b k) = n
      · obtain ⟨b,hb,k,hk,hk'⟩ := e
        exact ⟨_,hb,fun _ ha _ hh he ↦ (ZFSet.pair_inj.mp (hji.apply_inj
          (ZFSet.pair_mem_prod.mpr ⟨hb,hk⟩) (ZFSet.pair_mem_prod.mpr ⟨ha,hh⟩)
          (hk'.trans he.symm))).1⟩
      exact ⟨_,empty_mem_finSubsetsIn omega_mem,fun _ hb _ hk h ↦ (e ⟨_,hb,_,hk,h⟩).elim⟩
  refine ⟨s,f,hf,fun a ha k hk ↦ ?_⟩
  let g (i : ℕ) := apply j (P₂ a (zfNat i))
  have hm (i : ℕ) := ZFSet.pair_mem_prod.mpr ⟨ha,zfNat_mem_omega i⟩
  have hi : Function.Injective g := fun i j h ↦ zfNat_injective
    (ZFSet.pair_inj.mp (hji.apply_inj (hm i) (hm j) h)).2
  obtain ⟨l,rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨i,hi'⟩ : ∃ i, zfNat l ∈ g i := by
    by_contra! hh
    refine (Set.infinite_range_of_injective hi) ((finite_zfNat (l + 1)).subset ?_)
    rintro _ ⟨i,rfl⟩
    obtain ⟨n,e⟩ := mem_omega_iff.mp (apply_mem_codomain hji.1 (hm i))
    have e' : g i = zfNat n := e
    have h := hh i
    rw [e',zfNat_mem_iff] at h
    rw [Set.mem_ofPred_eq,e',zfNat_mem_iff]
    omega
  exact ⟨_,apply_mem_codomain hji.1 (hm i),hi',he _ (apply_mem_codomain hji.1 (hm i))
    a ha _ (zfNat_mem_omega i) rfl⟩

variable {D : Setup M}

private def pos (D : Setup M) (t x : Z) := apply D.s (P₂ t x)
private theorem pos_nat (D : Setup M) (ht : t ∈ H M) (hx : x ∈ aleph1In M) :
    pos D t x ∈ Ω := apply_mem_codomain D.fn (ZFSet.pair_mem_prod.mpr ⟨ht,hx⟩)

private def facts (S : Z) := ×ₛ (×ₛ S S) (×ₛ Ω Ω)
private def edgeAt (x y n : Z) := P₂ (P₂ x y) (P₂ ∅ n)
private def cutsAt (t x k : Z) := P₂ (P₂ t x) (P₂ (zfNat 1) k)
private def supp (p : Z) := dom (dom p) ∪ ran (dom p)

private def Says (D : Setup M) (p t x c : Z) := ∃ r ∈ apply t (P₂ (P₂ x (pos D t x)) c), r ⊆ p

private def Raw (D : Setup M) (p : Z) :=
  (∀ x ∈ H M, ∀ y ∈ H M, ∀ n ∈ Ω, edgeAt x y n ∈ p →
    ∀ m ∈ Ω, edgeAt x y m ∈ p → n = m) ∧
  (∀ t ∈ H M, ∀ x ∈ H M, ∀ k ∈ Ω, cutsAt t x k ∈ p → ∃ c ∈ Ω, Says D p t x c) ∧
  ∀ t ∈ H M, ∀ x ∈ H M, ∀ y ∈ H M, ∀ n ∈ Ω, edgeAt x y n ∈ p →
    ∀ k ∈ n, cutsAt t x k ∈ p → ∀ l ∈ n, cutsAt t y l ∈ p →
      ∃ c ∈ Ω, Says D p t x c ∧ Says D p t y c ∧ (pos D t x ∈ apply D.colors n ↔ c = ∅)

private def conditions (D : Setup M) :=
  ZFSet.sep (Raw D) (finSubsetsIn M (facts (H M)))

private theorem fm (hS : S ∈ M) : facts S ∈ M :=
  prod_mem (prod_mem hS hS) (prod_mem omega_mem omega_mem)

private theorem conditions_mem : conditions D ∈ M := by
  have h := hm (M := M)
  have h₁ := D.mem
  have h₃ := D.cm
  have h₂ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  refine sep_mem_of_definable ?_ (finSubsetsIn_mem (fm hm))
  unfold Raw Says edgeAt cutsAt pos
  zfdef

private def Legal (D : Setup M) (p : Z) := p ∈ conditions D

private theorem nil : Legal D ∅ := by
  refine ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn (fm hm), ?_⟩
  simp [Raw]

private def poset (D : Setup M) : ForcingPoset M :=
  supersetPoset (conditions_mem (D := D)) nil (fun _ _ ↦ ZFSet.empty_subset _)

private theorem le : (poset D).Le p q ↔ Legal D p ∧ Legal D q ∧ q ⊆ p := supersetPoset_le

private theorem Legal.raw (h : Legal D p) : Raw D p := (ZFSet.mem_sep.mp h).2
private theorem Legal.fin (h : Legal D p) : p ∈ finSubsetsIn M (facts (H M)) :=
  (ZFSet.mem_sep.mp h).1
private theorem Legal.mem (h : Legal D p) : p ∈ M := trans conditions_mem h
private theorem Legal.finite (h : Legal D p) : {x | x ∈ p}.Finite :=
  finite_of_mem_finSubsetsIn (fm hm) h.fin

private theorem Legal.sm (h : Legal D p) : supp p ∈ M :=
  union_mem (dom_mem (dom_mem h.mem)) (ran_mem (dom_mem h.mem))

private theorem Legal.sf (h : Legal D p) : {x | x ∈ supp p}.Finite := by
  have hf := finite_dom h.finite
  refine ((finite_dom hf).union (hf.image snd)).subset fun x hx ↦ ?_
  rcases ZFSet.mem_union.mp hx with e | e
  · exact .inl e
  obtain ⟨a,ha⟩ := mem_ran.mp e
  exact .inr ⟨_,ha,snd_pair⟩

private theorem Legal.sh (h : Legal D p) : supp p ⊆ H M := by
  have sub := subset_of_mem_finSubsetsIn (fm hm) h.fin
  intro x hx
  rcases ZFSet.mem_union.mp hx with e | e
  · obtain ⟨y,hy⟩ := mem_dom.mp e
    obtain ⟨z,hz⟩ := mem_dom.mp hy
    exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (sub hz)).1).1
  obtain ⟨y,hy⟩ := mem_ran.mp e
  obtain ⟨z,hz⟩ := mem_dom.mp hy
  exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (sub hz)).1).2

private theorem coords (h : P₂ (P₂ x y) z ∈ p) : x ∈ supp p ∧ y ∈ supp p :=
  ⟨ZFSet.mem_union.mpr (.inl (mem_dom.mpr ⟨_,mem_dom.mpr ⟨_,h⟩⟩)),
    ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨_,mem_dom.mpr ⟨_,h⟩⟩))⟩

private theorem Says.mono (h : Says D p t x c) (s : p ⊆ q) : Says D q t x c :=
  h.imp fun _ e ↦ ⟨e.1, fun _ a ↦ s (e.2 a)⟩

private def Agree (p q : Z) :=
  ∀ x ∈ supp p, x ∈ supp q → ∀ y ∈ supp p, y ∈ supp q →
    ∀ z ∈ ×ₛ Ω Ω, P₂ (P₂ x y) z ∈ p ↔ P₂ (P₂ x y) z ∈ q

private theorem Agree.flip (h : Agree p q) : Agree q p :=
  fun _ hx hx' _ hy hy' _ hz ↦ (h _ hx' hx _ hy' hy _ hz).symm

private theorem Agree.read (h : Agree p q) (hx : x ∈ supp p) (hy : y ∈ supp p)
    (hz : z ∈ ×ₛ Ω Ω) (a : P₂ (P₂ x y) z ∈ p ∨ P₂ (P₂ x y) z ∈ q) :
    P₂ (P₂ x y) z ∈ p := by
  rcases a with e | e
  · exact e
  exact (h _ hx (coords e).1 _ hy (coords e).2 _ hz).mpr e

private theorem Agree.path {l : Z} (h : Agree p q)
    (he : edgeAt x y n ∈ p) (hn : n ∈ Ω) (hk : k ∈ Ω) (hl : l ∈ Ω)
    (a : cutsAt t x k ∈ p ∨ cutsAt t x k ∈ q)
    (b : cutsAt t y l ∈ p ∨ cutsAt t y l ∈ q) :
    (edgeAt x y n ∈ p ∧ cutsAt t x k ∈ p ∧ cutsAt t y l ∈ p) ∨
    (edgeAt x y n ∈ q ∧ cutsAt t x k ∈ q ∧ cutsAt t y l ∈ q) := by
  by_cases ht : t ∈ supp p
  · exact .inl ⟨he,
      h.read ht (coords he).1 (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,hk⟩) a,
      h.read ht (coords he).2 (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,hl⟩) b⟩
  have ha := a.resolve_left fun e ↦ ht (coords e).1
  have hb := b.resolve_left fun e ↦ ht (coords e).1
  exact .inr ⟨h.flip.read (coords ha).2 (coords hb).2
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,hn⟩) (.inr he),ha,hb⟩

private theorem left_sub (p q : Z) : p ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
private theorem right_sub (p q : Z) : q ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

private theorem merge (h : Legal D p) (h' : Legal D q) (a : Agree p q) :
    Legal D (p ∪ q) := by
  have l := left_sub p q
  have r := right_sub p q
  refine ZFSet.mem_sep.mpr ⟨union_mem_finSubsetsIn (fm hm) h.fin h'.fin, ?_, ?_, ?_⟩
  · intro x hx y hy n hn e m hm' e'
    rcases ZFSet.mem_union.mp e with he | he
    · exact h.raw.1 _ hx _ hy _ hn he _ hm' (a.read (coords he).1 (coords he).2
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,hm'⟩) (ZFSet.mem_union.mp e'))
    exact h'.raw.1 _ hx _ hy _ hn he _ hm' (a.flip.read (coords he).1 (coords he).2
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,hm'⟩) (ZFSet.mem_union.mp e').symm)
  · intro t ht x hx k hk e
    rcases ZFSet.mem_union.mp e with he | he
    · obtain ⟨c,hc,hv⟩ := h.raw.2.1 _ ht _ hx _ hk he
      exact ⟨c,hc,hv.mono l⟩
    obtain ⟨c,hc,hv⟩ := h'.raw.2.1 _ ht _ hx _ hk he
    exact ⟨c,hc,hv.mono r⟩
  intro t ht x hx y hy n hn e k hk e₁ m hm' e₂
  have hk' := isOrdinal_omega.isTransitive _ hn hk
  have hm'' := isOrdinal_omega.isTransitive _ hn hm'
  have hb := ZFSet.mem_union.mp e₁
  have hd := ZFSet.mem_union.mp e₂
  have path : (edgeAt x y n ∈ p ∧ cutsAt t x k ∈ p ∧ cutsAt t y m ∈ p) ∨
      (edgeAt x y n ∈ q ∧ cutsAt t x k ∈ q ∧ cutsAt t y m ∈ q) :=
    (ZFSet.mem_union.mp e).elim (fun he ↦ a.path he hn hk' hm'' hb hd)
      (fun he ↦ (a.flip.path he hn hk' hm'' hb.symm hd.symm).symm)
  rcases path with ⟨e,b,d⟩ | ⟨e,b,d⟩
  · obtain ⟨c,hc,u,v,bit⟩ := h.raw.2.2 _ ht _ hx _ hy _ hn e _ hk b _ hm' d
    exact ⟨c,hc,u.mono l,v.mono l,bit⟩
  obtain ⟨c,hc,u,v,bit⟩ := h'.raw.2.2 _ ht _ hx _ hy _ hn e _ hk b _ hm' d
  exact ⟨c,hc,u.mono r,v.mono r,bit⟩

private theorem no_edge_cut : edgeAt a b n ≠ cutsAt t x k := by
  intro e
  have eq : ∅ = (zfNat 1 : Z) := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).2).1
  have h : ∅ ∈ (zfNat 1 : Z) := ZFSet.mem_insert _ _
  rw [← eq] at h
  exact ZFSet.notMem_empty _ h

private theorem add_cut (h : Legal D p) (ht : t ∈ H M) (hx : x ∈ H M)
    (hc : c ∈ Ω) (w : Says D p t x c) :
    ∃ q, Legal D q ∧ p ⊆ q ∧ ∃ k ∈ Ω, cutsAt t x k ∈ q := by
  let B := {n : Z | n ∈ Ω ∧ ∃ a b, edgeAt a b n ∈ p}
  have hd : B.Finite := by
    refine (h.finite.image (fun z ↦ snd (snd z))).subset ?_
    rintro n ⟨_,a,b,e⟩
    exact ⟨_,e,by simp [edgeAt]⟩
  obtain ⟨k,hk,high⟩ := exists_omega_bound_finite hd fun _ hn ↦ hn.1
  let q := insert (cutsAt t x k) p
  have sub : p ⊆ q := fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr e)
  have old {a b n} (e : edgeAt a b n ∈ q) : edgeAt a b n ∈ p :=
    (ZFSet.mem_insert_iff.mp e).resolve_left no_edge_cut
  have prev {a b n l r u} (hn : n ∈ Ω) (e : edgeAt a b n ∈ q) (hl : l ∈ n)
      (v : cutsAt r u l ∈ q) : cutsAt r u l ∈ p := by
    refine (ZFSet.mem_insert_iff.mp v).resolve_left fun eq ↦ ?_
    have el : l = k := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).2).2
    subst l
    exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive _ (high _ ⟨hn,a,b,old e⟩) hl)
  refine ⟨q,ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn (fm hm)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht,hx⟩,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,hk⟩⟩) h.fin,?_,?_,?_⟩,sub,
    k,hk,ZFSet.mem_insert _ _⟩
  · exact fun _ ha _ hb _ hn e _ hl e' ↦ h.raw.1 _ ha _ hb _ hn (old e) _ hl (old e')
  · intro r hr y hy l hl ev
    rcases ZFSet.mem_insert_iff.mp ev with eq | e
    · obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).1
      exact ⟨_,hc,w.mono sub⟩
    obtain ⟨d,hd,hw⟩ := h.raw.2.1 _ hr _ hy _ hl e
    exact ⟨d,hd,hw.mono sub⟩
  intro r hr a ha b hb n hn e l hl u m hm' v
  obtain ⟨d,hd,u',v',bit⟩ := h.raw.2.2 _ hr _ ha _ hb _ hn (old e)
    _ hl (prev hn e hl u) _ hm' (prev hn e hm' v)
  exact ⟨d,hd,u'.mono sub,v'.mono sub,bit⟩

private theorem add_edge (h : Legal D p) (ha : a ∈ H M) (hb : b ∈ H M) (hn : n ∈ Ω)
    (fresh : ∀ k, edgeAt a b k ∉ p)
    (same : ∀ t ∈ H M, ∀ k ∈ Ω, cutsAt t a k ∈ p → ∀ l ∈ Ω, cutsAt t b l ∈ p →
      ∃ c ∈ Ω, Says D p t a c ∧ Says D p t b c ∧ (pos D t a ∈ apply D.colors n ↔ c = ∅)) :
    Legal D (insert (edgeAt a b n) p) := by
  let q := insert (edgeAt a b n) p
  have sub : p ⊆ q := fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr e)
  have old {r x k} (e : cutsAt r x k ∈ q) : cutsAt r x k ∈ p :=
    (ZFSet.mem_insert_iff.mp e).resolve_left no_edge_cut.symm
  refine ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn (fm hm)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha,hb⟩,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,hn⟩⟩) h.fin,?_,?_,?_⟩
  · intro x hx y hy k hk e l hl v
    rcases ZFSet.mem_insert_iff.mp e with eq | eo <;>
      rcases ZFSet.mem_insert_iff.mp v with eq' | vo
    · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (eq.trans eq'.symm)).2).2
    · obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).1
      exact (fresh _ vo).elim
    · obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq').1
      exact (fresh _ eo).elim
    exact h.raw.1 _ hx _ hy _ hk eo _ hl vo
  · intro t ht x hx k hk e
    obtain ⟨d,hd,hw⟩ := h.raw.2.1 _ ht _ hx _ hk (old e)
    exact ⟨d,hd,hw.mono sub⟩
  intro t ht x hx y hy m hm' e k hk u l hl v
  rcases ZFSet.mem_insert_iff.mp e with eq | e
  · have : m = n := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).2).2
    subst m
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).1
    obtain ⟨c,hc,u',v',bit⟩ := same _ ht _ (isOrdinal_omega.isTransitive _ hm' hk) (old u)
      _ (isOrdinal_omega.isTransitive _ hm' hl) (old v)
    exact ⟨c,hc,u'.mono sub,v'.mono sub,bit⟩
  obtain ⟨c,hc,u',v',bit⟩ := h.raw.2.2 _ ht _ hx _ hy _ hm' e _ hk (old u) _ hl (old v)
  exact ⟨c,hc,u'.mono sub,v'.mono sub,bit⟩

private theorem Legal.trace (h : Legal D p) (hr : S ∈ M) :
    p ∩ facts S ∈ finSubsetsIn M (facts S) :=
  mem_finSubsetsIn_of_finite (fm hr) (h.finite.subset fun _ e ↦ (ZFSet.mem_inter.mp e).1)
    fun _ e ↦ (ZFSet.mem_inter.mp e).2

private theorem agree_of_trace (hs : supp p ∩ supp q ⊆ S)
    (eq : p ∩ facts S = q ∩ facts S) : Agree p q := by
  intro x hx hx' y hy hy' z hz
  have h : P₂ (P₂ x y) z ∈ facts S := ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hs (ZFSet.mem_inter.mpr ⟨hx,hx'⟩),
      hs (ZFSet.mem_inter.mpr ⟨hy,hy'⟩)⟩,hz⟩
  exact ⟨fun e ↦ (ZFSet.mem_inter.mp (show P₂ (P₂ x y) z ∈ q ∩ facts S from
    eq ▸ ZFSet.mem_inter.mpr ⟨e,h⟩)).1,
    fun e ↦ (ZFSet.mem_inter.mp (show P₂ (P₂ x y) z ∈ p ∩ facts S from
      eq.symm ▸ ZFSet.mem_inter.mpr ⟨e,h⟩)).1⟩

private theorem facts_cnt (hr : S ∈ M) (hc : IsCountableIn M S) :
    IsCountableIn M (finSubsetsIn M (facts S)) :=
  isCountableIn_finSubsetsIn (fm hr) (isCountableIn_prod (prod_mem hr hr)
    (prod_mem omega_mem omega_mem) (isCountableIn_prod hr hr hc hc)
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega))

private theorem ccc : HasCCC M (poset D) := by
  intro A ha ant
  by_contra hu
  have leg (p) (h : p ∈ A) : Legal D p := ant.1 h
  obtain ⟨f,hf,hff,he⟩ := exists_selector_of_definable ha (finSubsetsIn_mem hm)
    (P := fun p r ↦ r = supp p) (by unfold supp; zfdef)
    fun p h ↦ ⟨_,mem_finSubsetsIn_of_finite hm (leg _ h).sf (leg _ h).sh,rfl⟩
  obtain ⟨B,hb,hba,hbig,R,hr,hfr,-,hd⟩ := exists_uncountable_delta_subset ha hm hf hu hff
  have hc := facts_cnt hr (isCountableIn_of_isFiniteIn hr hfr)
  refine hbig (hasInjectionIn_trans hb (finSubsetsIn_mem (fm hr)) omega_mem
    (hasInjectionIn_of_selector hb (finSubsetsIn_mem (fm hr))
      (P := fun p u ↦ u = p ∩ facts R) (by have := fm hr; zfdef)
      (fun _ h ↦ ⟨_,(leg _ (hba h)).trace hr,rfl⟩) ?_) hc)
  intro p hp q hq u _ ep eq
  by_contra ne
  have hs := hd p hp q hq ne
  rw [he _ (hba hp),he _ (hba hq)] at hs
  have a := leg _ (hba hp)
  have b := leg _ (hba hq)
  have g := merge a b (agree_of_trace (fun _ e ↦ hs ▸ e) (ep.symm.trans eq))
  exact ant.2 _ (hba hp) _ (hba hq) ne ⟨_,g,le.mpr ⟨g,a,left_sub p q⟩,
    le.mpr ⟨g,b,right_sub p q⟩⟩

/-! ### Choosing the two endpoints of a new edge

A condition at the exterior vertex determines a finite pattern inside the
countable submodel. A vertex inside the submodel realises the same pattern.
Only the exterior endpoint needs to prescribe a bit of the colour for each tag.
-/

private def Matches (D : Setup M) (p x R u g : Z) : Prop :=
  x ∉ R ∧ apply p x ∩ facts R = u ∧
    ∀ t ∈ R, ∀ k ∈ Ω, cutsAt t x k ∈ apply p x → Says D (apply p x) t x (apply g t)

private theorem patterns (D : Setup M) (hm' : p ∈ M) :
    ∃ B ∈ M, ∀ R ∈ H M, ∀ u ∈ H M, ∀ g ∈ H M, ∀ x ∈ aleph1In M,
      P₂ (P₂ R (P₂ u g)) x ∈ B ↔ Matches D p x R u g := by
  have h := hm (M := M)
  have hs := D.mem
  have hw := aleph1In_mem (M := M)
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  let A (z x : Z) := ∃ R ∈ H M, ∃ u ∈ H M, ∃ g ∈ H M, z = P₂ R (P₂ u g) ∧
    Matches D p x R u g
  have hd : Definable2 M A := by
    unfold A Matches facts cutsAt Says pos
    zfdef
  refine ⟨_,pairSep_mem hd (prod_mem h (prod_mem h h)) hw,
    fun R hr u hu g hg x hx ↦ ⟨fun hz ↦ ?_,fun he ↦ ?_⟩⟩
  · obtain ⟨a,_,b,_,e,r,_,v,_,f,_,eq,he⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl,e⟩ := ZFSet.pair_inj.mp eq
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp e
    exact he
  exact ZFSet.mem_pairSep.mpr ⟨_,ZFSet.pair_mem_prod.mpr
    ⟨hr,ZFSet.pair_mem_prod.mpr ⟨hu,hg⟩⟩,_,hx,rfl,R,hr,u,hu,g,hg,rfl,he⟩

private theorem small_finite (ha : a ∈ M) (hf : {z | z ∈ a}.Finite) (hs : a ⊆ H M) :
    a ∈ H M := PartitionForcing.small_of_subset ha hs
      (smallIn_of_isCountableIn ha (isCountableIn_of_finite ha hf))

private theorem reflect {θ K B : Z} (hK : Model M θ K) (hb : B ∈ K)
    (hB : ∀ R ∈ H M, ∀ u ∈ H M, ∀ g ∈ H M, ∀ x ∈ aleph1In M,
      P₂ (P₂ R (P₂ u g)) x ∈ B ↔ Matches D p x R u g)
    (hx : x ∈ aleph1In M) (hout : x ∉ K) (h : Legal D (apply p x)) :
    ∃ y ∈ K, y ∈ aleph1In M ∧ y ∉ supp (apply p x) ∧ ∃ R ∈ M,
      {t | t ∈ R}.Finite ∧ R ⊆ K ∧ R ⊆ H M ∧ supp (apply p x) ∩ K ⊆ R ∧
      ∃ g ∈ M, ZFSet.IsFunc R Ω g ∧
        Matches D p x R (apply p x ∩ facts R) g ∧ Matches D p y R (apply p x ∩ facts R) g := by
  let R := supp (apply p x) ∩ K
  let u := apply p x ∩ facts R
  have hrm : R ∈ M := inter_mem h.sm hK.elem.1
  have hrf : {t | t ∈ R}.Finite := h.sf.subset fun _ e ↦ (ZFSet.mem_inter.mp e).1
  have hrk : R ⊆ K := fun _ e ↦ (ZFSet.mem_inter.mp e).2
  have hrh : R ⊆ H M := fun _ e ↦ h.sh (ZFSet.mem_inter.mp e).1
  have hr := small_finite hrm hrf hrh
  have hr' := hK.finite_mem hb hrf fun _ e ↦ hrk e
  have hu : u ∈ M := inter_mem h.mem (fm hrm)
  have huf : {z | z ∈ u}.Finite := h.finite.subset fun _ e ↦ (ZFSet.mem_inter.mp e).1
  have huk : u ⊆ K := by
    intro z hz
    obtain ⟨a,ha,b,hb',rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp hz).2
    obtain ⟨r,hr,s,hs,rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨i,hi,j,hj,rfl⟩ := ZFSet.mem_prod.mp hb'
    have sub := hK.countable_subset (hK.omega_mem hb) isCountableIn_omega
    exact hK.pair (hK.pair (hrk hr) (hrk hs)) (hK.pair (sub hi) (sub hj))
  have huh : u ∈ H M := by
    refine small_finite hu huf fun z hz ↦ ?_
    obtain ⟨a,ha,b,hb',rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp hz).2
    obtain ⟨r,hr,s,hs,rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨i,hi,j,hj,rfl⟩ := ZFSet.mem_prod.mp hb'
    exact hp (hp (hrh hr) (hrh hs)) (hp (hn hi) (hn hj))
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  have hxm := trans aleph1In_mem hx
  have hm' := h.mem
  have hs := D.mem
  obtain ⟨g,hg,hgf,hv'⟩ := exists_selector_of_definable hrm omega_mem
    (P := fun t c ↦ ∀ k ∈ Ω, cutsAt t x k ∈ apply p x → Says D (apply p x) t x c)
    (by unfold cutsAt Says pos; zfdef) fun t ht ↦ by
      by_cases e : ∃ k ∈ Ω, cutsAt t x k ∈ apply p x
      · obtain ⟨k,hk,e⟩ := e
        obtain ⟨c,hc,w⟩ := h.raw.2.1 _ (hrh ht) _ (hv hx) _ hk e
        exact ⟨c,hc,fun _ _ _ ↦ w⟩
      exact ⟨_,ZFSet.omega_zero,fun _ hk he ↦ (e ⟨_,hk,he⟩).elim⟩
  have hgf' : {z | z ∈ g}.Finite := by
    refine (hrf.image fun t ↦ P₂ t (apply g t)).subset fun z hz ↦ ?_
    obtain ⟨t,ht,c,_,rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ⟨_,ht,congrArg _ (apply_eq_of_mem (isFunction_of_isFunc hgf) hz)⟩
  have hgh : g ∈ H M := by
    refine small_finite hg hgf' fun z hz ↦ ?_
    obtain ⟨t,ht,c,hc,rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact hp (hrh ht) (hn hc)
  have hgk : g ∈ K := by
    refine hK.finite_mem hb hgf' fun z hz ↦ ?_
    obtain ⟨t,ht,c,hc,rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact hK.pair (hrk ht) (hK.countable_subset (hK.omega_mem hb) isCountableIn_omega hc)
  have hx' : Matches D p x R u g := ⟨fun e ↦ hout (hrk e),rfl,hv'⟩
  have hsec := hK.section_mem (hK.aleph1 hb) hb (hK.pair hr' (hK.pair
    (hK.finite_mem hb huf fun _ e ↦ huk e) hgk))
  obtain ⟨y,hyk,hy⟩ := hK.pick hsec
    ⟨_,ZFSet.mem_sep.mpr ⟨hx,(hB R hr u huh g hgh x hx).mpr hx'⟩⟩
  obtain ⟨hy,e⟩ := ZFSet.mem_sep.mp hy
  have hy' := (hB R hr u huh g hgh y hy).mp e
  exact ⟨y,hyk,hy,fun e ↦ hy'.1 (ZFSet.mem_inter.mpr ⟨e,hyk⟩),R,hrm,hrf,hrk,hrh,
    fun _ e ↦ e,g,hg,hgf,hx',hy'⟩

private theorem pair_high (hp' : p ∈ M) (hf : ZFSet.IsFunc (aleph1In M) (conditions D) p)
    (ha : ZFSet.IsFunc (aleph1In M) Ω a) :
    ∃ x ∈ aleph1In M, ∃ y ∈ aleph1In M, x ≠ y ∧
      ∃ r, Legal D r ∧ apply p x ⊆ r ∧ apply p y ⊆ r ∧
        ∃ n ∈ Ω, apply a x ∈ n ∧ apply a y ∈ n ∧ edgeAt x y n ∈ r := by
  obtain ⟨B,hb,hB⟩ := patterns D hp'
  obtain ⟨z,hz,hz'⟩ := exists_parameter (xs := [B,p,D.e]) (V := M)
    (by simp [hb,hp',D.em])
  obtain ⟨θ,K,hK,hsub⟩ := exists_model (singleton_mem hz) (isCountableIn_singleton hz)
  have h := hz' θ K hK (hsub (ZFSet.mem_singleton.mpr rfl))
  have hpk := h p (by simp)
  obtain ⟨x,hx,hout,hi⟩ := D.fresh hK (h D.e (by simp))
  have h₁ : Legal D (apply p x) := apply_mem_codomain hf hx
  obtain ⟨y,hyk,hy,hy',R,hr,hrf,hrk,hrh,hs,g,_,hgf,m,m'⟩ :=
    reflect hK (h B (by simp)) hB hx hout h₁
  have h₂ : Legal D (apply p y) := apply_mem_codomain hf hy
  have sk : supp (apply p y) ⊆ K := by
    have h' := hK.countable_subset (model_apply hK hpk hyk hf hy)
      (isCountableIn_of_finite h₂.mem h₂.finite)
    intro t ht
    rcases ZFSet.mem_union.mp ht with e | e
    · obtain ⟨r,f⟩ := mem_dom.mp e
      obtain ⟨s,h⟩ := mem_dom.mp f
      exact (hK.unpair (hK.unpair (h' h)).1).1
    obtain ⟨r,f⟩ := mem_ran.mp e
    obtain ⟨s,h⟩ := mem_dom.mp f
    exact (hK.unpair (hK.unpair (h' h)).1).2
  have hx' : x ∉ supp (apply p y) := fun e ↦ hout (sk e)
  have sub : supp (apply p x) ∩ supp (apply p y) ⊆ R := fun _ h ↦ hs
    (ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp h).1,sk (ZFSet.mem_inter.mp h).2⟩)
  have hm' := merge h₁ h₂ (agree_of_trace sub m'.2.1.symm)
  let J := {t : Z | t ∈ R ∧ apply g t = ∅}
  have hj : J.Finite := hrf.subset fun _ h ↦ h.1
  obtain ⟨A,hA,hAf,hAe⟩ := exists_isFiniteIn_of_finite (M := M)
    (hj.image fun t ↦ pos D t x) (by
      rintro _ ⟨t,ht,rfl⟩
      exact trans omega_mem (pos_nat D (hrh ht.1) hx))
  have hAs : A ⊆ Ω := by
    intro i h
    obtain ⟨t,ht,rfl⟩ := (hAe _).mp h
    exact pos_nat D (hrh ht.1) hx
  have bit (t) (ht : t ∈ R) : pos D t x ∈ A ↔ apply g t = ∅ := by
    rw [hAe]
    refine ⟨?_,fun e ↦ ⟨t,⟨ht,e⟩,rfl⟩⟩
    rintro ⟨u,hu,e⟩
    rw [← hi u (hrk hu.1) (hrh hu.1) t (hrk ht) (hrh ht) e]
    exact hu.2
  obtain ⟨k,hk,hk'⟩ := exists_omega_bound_finite (Set.finite_singleton (apply a x) |>.insert
    (apply a y)) (by
      rintro _ (rfl | h)
      · exact apply_mem_codomain ha hy
      rw [Set.mem_singleton_iff] at h
      exact h ▸ apply_mem_codomain ha hx)
  obtain ⟨n,hn,hkn,eq⟩ := D.repeatColor A ((mem_finSubsetsIn omega_mem).mpr
    ⟨hA,hAs,hAf⟩) _ hk
  have l := left_sub (apply p x) (apply p y)
  have r := right_sub (apply p x) (apply p y)
  have fresh (k) : edgeAt x y k ∉ apply p x ∪ apply p y := fun he ↦
    (ZFSet.mem_union.mp he).elim (fun e ↦ hy' (coords e).2) (fun e ↦ hx' (coords e).1)
  have tr := (isOrdinal_omega.mem hn).isTransitive _ hkn
  refine ⟨x,hx,y,hy,fun e ↦ hout (e ▸ hyk),_,add_edge hm' (hv hx) (hv hy) hn fresh ?_,
    fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr (l e)),
    fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr (r e)),n,hn,
    tr (hk' _ (.inr rfl)),tr (hk' _ (.inl rfl)),ZFSet.mem_insert _ _⟩
  intro t _ i hi f j hj f'
  have a := (ZFSet.mem_union.mp f).resolve_right fun e ↦ hx' (coords e).2
  have b := (ZFSet.mem_union.mp f').resolve_left fun e ↦ hy' (coords e).2
  have ht := sub (ZFSet.mem_inter.mpr ⟨(coords a).1,(coords b).1⟩)
  exact ⟨_,apply_mem_codomain hgf ht,(m.2.2 t ht i hi a).mono l,(m'.2.2 t ht j hj b).mono r,
    by rw [eq]; exact bit t ht⟩

private theorem hc (ha : a ∈ M) (h : a ⊆ H M) (hi : IsCountableIn M a) : a ∈ H M :=
  PartitionForcing.small_of_subset ha h (smallIn_of_isCountableIn ha hi)

/-! ### Reading functions from the generic filter -/

private theorem Legal.inH (h : Legal D p) : p ∈ H M := by
  refine hc h.mem ?_ (isCountableIn_of_isFiniteIn h.mem (isFiniteIn_of_finite h.mem h.finite))
  intro z hz
  obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp (subset_of_mem_finSubsetsIn (fm hm) h.fin hz)
  obtain ⟨a,ha,b,hb,rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨c,hc',d,hd,rfl⟩ := ZFSet.mem_prod.mp hy
  exact hp (hp ha hb) (hp (hn hc') (hn hd))

private theorem name_small (ha : a ∈ M) (hsub : a ⊆ H M) (hs : SmallIn M a)
    (h : t ∈ funsIn M (×ₛ a Ω) (antichainsIn M (poset D))) :
    t ∈ H M := by
  have h₂ := aleph1In_mem (M := M)
  have hX := prod_mem ha omega_mem
  obtain ⟨ht,hf⟩ := (mem_funsIn hX (antichainsIn_mem (poset D))).mp h
  have hf' := isFunction_of_isFunc hf
  refine PartitionForcing.small_of_subset ht ?_ (hasInjectionIn_trans ht hX h₂
    (hasInjectionIn_of_selector ht hX (P := fun z x ↦ z = P₂ x (apply t x)) (by zfdef)
      (fun z hz ↦ ?_) (fun _ _ _ _ _ _ e e' ↦ e.trans e'.symm))
    (size_product 1 ha omega_mem hs (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)))
  · intro z hz
    obtain ⟨x,hx,A,ha,rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨a,ha',b,hb,rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨hm',hant⟩ := (mem_antichainsIn (poset D)).mp ha
    exact hp (hp (hsub ha') (hn hb))
      (hc hm' (fun _ h ↦ Legal.inH (D := D) (hant.1 h)) (ccc (D := D) _ hm' hant))
  obtain ⟨x,hx,y,_,rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ⟨x,hx,congrArg _ (apply_eq_of_mem hf' hz).symm⟩

variable {N : CTM.{0}} {G : Set Z} {F L : Z}

private def Signal (p t x c : Z) := ∃ r ∈ apply t (P₂ x c), r ⊆ p

private theorem Signal.mono (h : Signal p t x c) (s : p ⊆ q) : Signal q t x c :=
  h.imp fun _ e ↦ ⟨e.1, fun _ a ↦ s (e.2 a)⟩

private structure Reads (M : Set Z) [TransitiveModel M] (G : Set Z) (F S t : Z) : Prop where
  tag : t ∈ H M
  read : ∀ x ∈ S, ∀ y ∈ Ω, P₂ x y ∈ F ↔ ∃ p ∈ G, Signal p t x y

private theorem name {D : Setup N.carrier} (hg : IsGeneric (poset D) G)
    (hs : S ∈ N.carrier) (hsub : S ⊆ H N.carrier) (hsz : SmallIn N.carrier S)
    (hf : F ∈ (N.extend _ hg).carrier) :
    ∃ t, Reads N.carrier G F S t := by
  obtain ⟨τ,hτ,hτn,rfl⟩ := hf
  have hX := prod_mem hs omega_mem
  obtain ⟨t,ht,-,hr⟩ := ccc_nice_antichain_map N (poset D) hX hτ hτn
  have htf := ((mem_funsIn hX (antichainsIn_mem _)).mp ht).2
  refine ⟨t,name_small hs hsub hsz ht,fun x hx y hy ↦ ?_⟩
  have hxy := ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩
  refine (hr _ hxy G hg).trans ⟨?_,?_⟩
  · exact fun ⟨p,hp,hpg⟩ ↦ ⟨p,hpg,p,hp,fun _ e ↦ e⟩
  rintro ⟨p,hpg,q,hq,sub⟩
  have hq' := ((mem_antichainsIn _).mp (apply_mem_codomain htf hxy)).2.1 hq
  exact ⟨q,hq,hg.upward hpg hq' (le.mpr ⟨hg.subset hpg,hq',sub⟩)⟩

private theorem high (hg : IsGeneric (poset D) G)
    (hf : ZFSet.IsFunc (aleph1In M) Ω F) (hw : Reads M G F (aleph1In M) t) :
    ∃ i ∈ aleph1In M, ∃ j ∈ aleph1In M, i ≠ j ∧ ∃ n ∈ Ω, apply F i ∈ n ∧
      apply F j ∈ n ∧ ∃ p ∈ G, edgeAt i j n ∈ p := by
  let W := aleph1In M
  have hW := aleph1In_mem (M := M)
  have ht := trans hm hw.tag
  let Q (p : Z) := ∃ i ∈ W, ∃ j ∈ W, i ≠ j ∧ ∃ n ∈ Ω, ∃ x ∈ n, ∃ y ∈ n,
    Signal p t i x ∧ Signal p t j y ∧ edgeAt i j n ∈ p
  have hd : Definable1 M Q := by
    unfold Q W Signal edgeAt
    zfdef
  obtain ⟨q,hq,-,hq'⟩ := hg.exists_decides hg.one_mem hd
  rcases hq' with ⟨i,hi,j,hj,ne,n,hn,x,hx,y,hy,h₁,h₂,h⟩ | hq'
  · have eq := apply_eq_of_mem (isFunction_of_isFunc hf)
      ((hw.read _ hi _ (isOrdinal_omega.isTransitive _ hn hx)).mpr ⟨_,hq,h₁⟩)
    have eq' := apply_eq_of_mem (isFunction_of_isFunc hf)
      ((hw.read _ hj _ (isOrdinal_omega.isTransitive _ hn hy)).mpr ⟨_,hq,h₂⟩)
    exact ⟨i,hi,j,hj,ne,n,hn,eq ▸ hx,eq' ▸ hy,q,hq,h⟩
  have hm' := conditions_mem (D := D)
  have hqm := trans hm' (hg.subset hq)
  obtain ⟨a,ha,haf,ha'⟩ : ∃ a ∈ M, ZFSet.IsFunc W Ω a ∧
      ∀ i ∈ W, ∃ p ∈ conditions D, q ⊆ p ∧ Signal p t i (apply a i) :=
    exists_selector_of_definable hW omega_mem
      (P := fun i x ↦ ∃ p ∈ conditions D, q ⊆ p ∧ Signal p t i x)
      (by unfold Signal; zfdef) fun i hi ↦ by
        have hx := apply_mem_codomain hf hi
        obtain ⟨p,hp,hp'⟩ := (hw.read _ hi _ hx).mp (pair_apply_mem_of_isFunc hf hi)
        obtain ⟨r,hr,hrq,hrp⟩ := hg.directed hq hp
        exact ⟨_,hx,r,hg.subset hr,(le.mp hrq).2.2,hp'.mono (le.mp hrp).2.2⟩
  obtain ⟨p,hp,hpf,hp'⟩ := exists_selector_of_definable hW hm'
    (P := fun i u ↦ q ⊆ u ∧ Signal u t i (apply a i)) (by unfold Signal; zfdef) ha'
  obtain ⟨i,hi,j,hj,ne,r,hr,li,lj,n,hn,ax,ay,e⟩ := pair_high hp hpf haf
  exact (hq' _ hr (le.mpr ⟨hr,hg.subset hq,fun _ e ↦ li ((hp' _ hi).1 e)⟩)
    ⟨i,hi,j,hj,ne,n,hn,_,ax,_,ay,(hp' i hi).2.mono li,(hp' j hj).2.mono lj,e⟩).elim

private theorem get_cut (hg : IsGeneric (poset D) G)
    (hf : ZFSet.IsFunc (×ₛ (aleph1In M) Ω) Ω F)
    (hw : Reads M G F (×ₛ (aleph1In M) Ω) t) (hx : x ∈ aleph1In M) :
    ∃ k ∈ Ω, ∃ p ∈ G, cutsAt t x k ∈ p := by
  have hx' := ZFSet.pair_mem_prod.mpr ⟨hx,pos_nat D hw.tag hx⟩
  have hc := apply_mem_codomain hf hx'
  obtain ⟨p,hp,hpv⟩ := (hw.read _ hx' _ hc).mp (pair_apply_mem_of_isFunc hf hx')
  have ht := trans hm hw.tag
  have hxm := trans (aleph1In_mem (M := M)) hx
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  obtain ⟨q,hq,⟨k,hk,he⟩,-⟩ := hg.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ k ∈ Ω, cutsAt t x k ∈ q) (by unfold cutsAt; zfdef)
    fun r hr hrp ↦ by
      obtain ⟨u,hu,sub,w⟩ := add_cut (D := D) hr hw.tag (hv hx) hc (hpv.mono (le.mp hrp).2.2)
      exact ⟨u,hu,le.mpr ⟨hu,hr,sub⟩,w⟩
  exact ⟨_,hk,_,hq,he⟩

private theorem equality {l : Z} (hg : IsGeneric (poset D) G)
    (hf : ZFSet.IsFunc (×ₛ (aleph1In M) Ω) Ω F)
    (hw : Reads M G F (×ₛ (aleph1In M) Ω) t)
    (hx : x ∈ aleph1In M) (hy : y ∈ aleph1In M) (hn : n ∈ Ω)
    (hk : k ∈ n) (hl : l ∈ n)
    (e : ∃ p ∈ G, edgeAt x y n ∈ p) (a : ∃ p ∈ G, cutsAt t x k ∈ p)
    (b : ∃ p ∈ G, cutsAt t y l ∈ p) :
    apply F (P₂ x (pos D t x)) = apply F (P₂ y (pos D t y)) ∧
      (pos D t x ∈ apply D.colors n ↔ apply F (P₂ x (pos D t x)) = ∅) := by
  obtain ⟨p,hp,he⟩ := e
  obtain ⟨q,hq,ha⟩ := a
  obtain ⟨r,hr,hb⟩ := b
  obtain ⟨u,hu,up,uq⟩ := hg.directed hp hq
  obtain ⟨v,hv',vu,vr⟩ := hg.directed hu hr
  have h : Legal D v := hg.subset hv'
  obtain ⟨c,hc,h₁,h₂,bit⟩ := h.raw.2.2 _ hw.tag _ (hv hx) _ (hv hy) _ hn
    ((le.mp vu).2.2 ((le.mp up).2.2 he)) _ hk ((le.mp vu).2.2 ((le.mp uq).2.2 ha))
    _ hl ((le.mp vr).2.2 hb)
  have eq := apply_eq_of_mem (isFunction_of_isFunc hf)
    ((hw.read _ (ZFSet.pair_mem_prod.mpr ⟨hx,pos_nat D hw.tag hx⟩) _ hc).mpr ⟨_,hv',h₁⟩)
  have eq' := apply_eq_of_mem (isFunction_of_isFunc hf)
    ((hw.read _ (ZFSet.pair_mem_prod.mpr ⟨hy,pos_nat D hw.tag hy⟩) _ hc).mpr ⟨_,hv',h₂⟩)
  exact ⟨eq.trans eq'.symm,by rw [eq]; exact bit⟩

private def Level (G : Set Z) (x y n : Z) :=
  (n = ∅ ∨ ∃ p ∈ G, edgeAt x y n ∈ p) ∧
    ∀ m ∈ Ω, ∀ p ∈ G, edgeAt x y m ∈ p → n = m

private theorem level (hg : IsGeneric (poset D) G) (hx : x ∈ aleph1In M)
    (hy : y ∈ aleph1In M) : ∃ n ∈ Ω, Level G x y n := by
  by_cases h : ∃ n ∈ Ω, ∃ p ∈ G, edgeAt x y n ∈ p
  · obtain ⟨n,hn,p,hp,he⟩ := h
    refine ⟨n,hn,.inr ⟨p,hp,he⟩,fun m hm' q hq he' ↦ ?_⟩
    obtain ⟨r,hr,rp,rq⟩ := hg.directed hp hq
    have h : Legal D r := hg.subset hr
    exact h.raw.1 _ (hv hx) _ (hv hy) _ hn ((le.mp rp).2.2 he)
      _ hm' ((le.mp rq).2.2 he')
  exact ⟨_,ZFSet.omega_zero,.inl rfl,fun m hm' p hp e ↦ (h ⟨m,hm',p,hp,e⟩).elim⟩

private theorem matrix {D : Setup N.carrier} (hg : IsGeneric (poset D) G) :
    ∃ L ∈ funsIn (N.extend _ hg).carrier (×ₛ (aleph1In N.carrier) (aleph1In N.carrier)) Ω,
      ∀ x ∈ aleph1In N.carrier, ∀ y ∈ aleph1In N.carrier,
        Level G x y (apply L (P₂ x y)) := by
  let W := aleph1In N.carrier
  let E := (N.extend _ hg).carrier
  let A := genericSet (poset D) G
  have hw : W ∈ E := subset_genericExtension _ hg.one_mem (aleph1In_mem (M := N.carrier))
  have ha : A ∈ E := genericSet_mem_genericExtension _ hg.toIsFilter
  let B (x y n : Z) := (n = ∅ ∨ ∃ p ∈ A, edgeAt x y n ∈ p) ∧
    ∀ m ∈ Ω, ∀ p ∈ A, edgeAt x y m ∈ p → n = m
  have e (x y n) : B x y n ↔ Level G x y n := by
    simp only [B, A, Level, mem_genericSet hg.subset]
  obtain ⟨L,hL,hf,hv'⟩ := exists_selector_of_definable (prod_mem hw hw) omega_mem
    (P := fun z n ↦ ∀ x ∈ W, ∀ y ∈ W, z = P₂ x y → B x y n)
    (by unfold B edgeAt; zfdef) fun z hz ↦ by
      obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨n,hn,h⟩ := level hg hx hy
      refine ⟨n,hn,fun a _ b _ eq ↦ ?_⟩
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp eq
      exact (e _ _ _).mpr h
  exact ⟨L,(mem_funsIn (prod_mem hw hw) omega_mem).mpr ⟨hL,hf⟩,
    fun x hx y hy ↦ (e _ _ _).mp (hv' _ (ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩) x hx y hy rfl)⟩

private theorem table {D : Setup N.carrier} (hg : IsGeneric (poset D) G) :
    TableIn (N.extend _ hg).carrier := by
  let W := aleph1In N.carrier
  let E := (N.extend _ hg).carrier
  let A := genericSet (poset D) G
  have sub : N.carrier ⊆ E := subset_genericExtension _ hg.one_mem
  have hw : W ∈ E := sub aleph1In_mem
  have ha : A ∈ E := genericSet_mem_genericExtension _ hg.toIsFilter
  obtain ⟨L,hL,hl⟩ := matrix hg
  have lf := ((mem_funsIn (prod_mem hw hw) omega_mem).mp hL).2
  unfold TableIn
  rw [ccc_aleph1In_eq N _ ccc hg]
  refine ⟨D.colors,sub D.cm,L,hL,?_,?_⟩
  · intro F hF
    obtain ⟨hf,hff⟩ := (mem_funsIn hw omega_mem).mp hF
    obtain ⟨t,ht⟩ := name hg aleph1In_mem (fun _ h ↦ hv h)
      (hasInjectionIn_refl aleph1In_mem) hf
    obtain ⟨x,hx,y,hy,ne,n,hn,ax,ay,p,hp,he⟩ := high hg hff ht
    refine ⟨x,hx,y,hy,ne,?_⟩
    rw [(hl _ hx _ hy).2 _ hn _ hp he]
    exact ⟨ax,ay⟩
  intro F hF
  have h₁ := aleph1In_mem (M := N.carrier)
  obtain ⟨hf,hff⟩ := (mem_funsIn (prod_mem hw omega_mem) omega_mem).mp hF
  have hsub : ×ₛ W Ω ⊆ H N.carrier := by
    intro z hz
    obtain ⟨a,ha,b,hb,rfl⟩ := ZFSet.mem_prod.mp hz
    exact hp (hv ha) (hn hb)
  obtain ⟨t,ht⟩ := name hg (prod_mem h₁ omega_mem) hsub
    (size_product 1 h₁ omega_mem (hasInjectionIn_refl h₁)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hf
  have htm := sub (trans hm ht.tag)
  have ho := trans (omega_mem (M := E)) (zfNat_mem_omega 1)
  have hs := sub D.mem
  obtain ⟨s,hsm,hsf,hs'⟩ := exists_selector_of_definable hw omega_mem
    (P := fun x z ↦ z = pos D t x) (by unfold pos; zfdef)
    fun x hx ↦ ⟨_,pos_nat D ht.tag hx,rfl⟩
  obtain ⟨k,hk,hkf,he⟩ := exists_selector_of_definable hw omega_mem
    (P := fun x z ↦ ∃ p ∈ A, cutsAt t x z ∈ p) (by unfold cutsAt; zfdef)
    fun x hx ↦ by
      obtain ⟨l,h₁,p,hp,hc⟩ := get_cut hg hff ht hx
      exact ⟨l,h₁,p,(mem_genericSet hg.subset).mpr hp,hc⟩
  have hc (x) (hx : x ∈ W) : ∃ p ∈ G, cutsAt t x (apply k x) ∈ p := by
    obtain ⟨p,hp,e⟩ := he x hx
    exact ⟨p,(mem_genericSet hg.subset).mp hp,e⟩
  refine ⟨s,(mem_funsIn hw omega_mem).mpr ⟨hsm,hsf⟩,
    k,(mem_funsIn hw omega_mem).mpr ⟨hk,hkf⟩,fun x hx y hy ax ay ↦ ?_⟩
  have ed := (hl _ hx _ hy).1.resolve_left fun e ↦ ZFSet.notMem_empty _ (e ▸ ax)
  rw [hs' _ hx,hs' _ hy]
  exact equality hg hff ht hx hy (apply_mem_codomain lf (ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩))
    ax ay ed (hc _ hx) (hc _ hy)

end Ground

/-- The labelled graph exists in a ccc extension of a constructible model. -/
public def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨φ,hs,hφ⟩ := sentence
  obtain ⟨N,_,gch,_⟩ := exists_ctm_constructible.{0}
  obtain ⟨D⟩ := Ground.setup gch
  obtain ⟨G,hg,-⟩ := exists_generic N (Ground.poset D) (Ground.nil (D := D))
  exact ⟨φ,hs,hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _),N.extend _ hg,
    (hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _)).mpr (Ground.table hg)⟩

end

end TopologyByExample.OpenProblems.Resolved.TbeOp2972
