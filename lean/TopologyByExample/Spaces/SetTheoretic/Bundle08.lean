/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Topology.Compactness.Compact
public import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle10
public import TopologyByExample.Theorems.SetTheoretic.Bundle11

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle08`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CHBouquetProfiles
section _Consolidated_001

/-!
# Three biconnected spaces under the continuum hypothesis

The bouquet over Balogh's space fails countable metacompactness while preserving hereditary
normality. Adding a Cantor cube to the fibre gives a normal example with a nonnormal
subspace. Taking the first uncountable ordinal as fibre instead gives countable
metacompactness and hereditary normality without perfect normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.CHBouquet

variable (hCH : continuum.{0} = aleph 1)

/-- A distinguished port of the complete metric example. -/
def port : Conj5Complete.ports hCH :=
  ⟨_, (Conj5Complete.infinite_ports hCH).nonempty.some_mem⟩

/-- Replace a port in the complete metric example by the specified fibre. -/
abbrev Over (B : Type) := PortBouquet.Space B (port hCH)

/-- The bouquet whose fibre is the sum of Balogh's space and the Cantor cube of weight continuum. -/
abbrev BaloghCube := Over hCH (Balogh.Space ⊕ CantorContinuumCube)

/-- The bouquet whose fibre is Balogh's Dowker space. -/
abbrev BaloghOnly := Over hCH Balogh.Space

/-- The bouquet whose fibre is the space of countable ordinals. -/
abbrev Ordinal := Over hCH OmegaOne

private theorem closed_ports (s) (hs : s ⊆ Conj5Complete.ports hCH) : IsClosed s :=
  Conj5Complete.isClosed_of_subset_ports hCH hs

variable (B : Type) [TopologicalSpace B]

private theorem connected_profile [Nonempty B] [TotallyDisconnectedSpace B] :
    BiconnectedSpace (Over hCH B) ∧ ¬HasDispersionPoint (Over hCH B) := by
  apply PortBouquet.biconnected_no_dispersion B (port hCH) (closed_ports hCH)
    (Conj5Complete.infinite_ports hCH)
    (fun f hf ↦ (Conj5Complete.isConnected_compl_finite hCH f hf).isPreconnected)
  intro A D hA hD hn hm
  obtain ⟨z, hz, hp, ha, hd⟩ := Conj5Complete.common_port_avoiding hCH (port hCH) A D hA hD hn hm
  exact ⟨z, ⟨ha, hd⟩, hz, hp⟩

private theorem not_strong [Nonempty B] : ¬StronglyConnectedSpace (Over hCH B) := by
  apply PortBouquet.not_stronglyConnectedSpace
  intro h
  exact not_subsingleton_iff_nontrivial.mpr (inferInstance : Nontrivial (Conj5Complete.Space hCH))
    (subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace)

private theorem normal [NormalSpace B] : NormalSpace (Over hCH B) := by
  let : NormalSpace (B ⊕ PortBouquet.Other (port hCH)) := normalSpace_sum_iff.mpr
    ⟨inferInstance, inferInstance⟩
  exact PortAdjunction.normalSpace (closed_ports hCH)

private theorem completely_normal [CompletelyNormalSpace B] :
    CompletelyNormalSpace (Over hCH B) := by
  let : CompletelyNormalSpace (B ⊕ PortBouquet.Other (port hCH)) :=
    completelyNormalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact PortAdjunction.completelyNormalSpace (closed_ports hCH)

private theorem hausdorff [NormalSpace B] [T1Space B] : T2Space (Over hCH B) := by
  let : NormalSpace (Over hCH B) := normal hCH B
  let : T1Space (Over hCH B) := PortAdjunction.t1Space (closed_ports hCH)
  infer_instance

private theorem embedding : IsClosedEmbedding (PortBouquet.base B (port hCH)) :=
  PortBouquet.isClosedEmbedding_base B (port hCH) (closed_ports hCH)

namespace BaloghCube

private local instance : TotallyDisconnectedSpace (Balogh.Space ⊕ CantorContinuumCube) :=
  totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

theorem nonempty : Nonempty (BaloghCube hCH) := inferInstance

theorem nontrivial : Nontrivial (BaloghCube hCH) := inferInstance

theorem t2Space : T2Space (BaloghCube hCH) :=
  hausdorff hCH (Balogh.Space ⊕ CantorContinuumCube)

theorem biconnectedSpace : BiconnectedSpace (BaloghCube hCH) :=
  (connected_profile hCH (Balogh.Space ⊕ CantorContinuumCube)).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint (BaloghCube hCH) :=
  (connected_profile hCH (Balogh.Space ⊕ CantorContinuumCube)).2

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace (BaloghCube hCH) :=
  not_strong hCH (Balogh.Space ⊕ CantorContinuumCube)

theorem normalSpace : NormalSpace (BaloghCube hCH) := normal hCH _

theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (BaloghCube hCH) := fun _ ↦
  CantorContinuumCube.not_completelyNormalSpace
    (completelyNormalSpace_sum_iff.mp
      (embedding hCH (Balogh.Space ⊕ CantorContinuumCube)).isInducing.completelyNormalSpace).2

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (BaloghCube hCH) := fun _ ↦
  Balogh.not_countablyMetacompactSpace
    (countablyMetacompactSpace_sum_iff.mp
      (embedding hCH (Balogh.Space ⊕ CantorContinuumCube)).countablyMetacompactSpace).1

end BaloghCube

namespace BaloghOnly

theorem nonempty : Nonempty (BaloghOnly hCH) := inferInstance

theorem nontrivial : Nontrivial (BaloghOnly hCH) := inferInstance

theorem t2Space : T2Space (BaloghOnly hCH) :=
  hausdorff hCH Balogh.Space

theorem biconnectedSpace : BiconnectedSpace (BaloghOnly hCH) :=
  (connected_profile hCH Balogh.Space).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint (BaloghOnly hCH) :=
  (connected_profile hCH Balogh.Space).2

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace (BaloghOnly hCH) :=
  not_strong hCH Balogh.Space

theorem completelyNormalSpace : CompletelyNormalSpace (BaloghOnly hCH) := completely_normal hCH _

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (BaloghOnly hCH) := fun _ ↦
  Balogh.not_countablyMetacompactSpace (embedding hCH _).countablyMetacompactSpace

end BaloghOnly

namespace Ordinal

private local instance : TotallySeparatedSpace OmegaOne := totallySeparatedSpace_of_wellFoundedLT

theorem nonempty : Nonempty (Ordinal hCH) := inferInstance

theorem nontrivial : Nontrivial (Ordinal hCH) := inferInstance

theorem t2Space : T2Space (Ordinal hCH) :=
  hausdorff hCH OmegaOne

theorem biconnectedSpace : BiconnectedSpace (Ordinal hCH) :=
  (connected_profile hCH OmegaOne).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint (Ordinal hCH) :=
  (connected_profile hCH OmegaOne).2

theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace (Ordinal hCH) :=
  not_strong hCH OmegaOne

theorem completelyNormalSpace : CompletelyNormalSpace (Ordinal hCH) := completely_normal hCH _

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (Ordinal hCH) := fun _ ↦
  OmegaOne.not_perfectlyNormalSpace (embedding hCH _).isInducing.perfectlyNormalSpace

theorem countablyMetacompactSpace : CountablyMetacompactSpace (Ordinal hCH) := by
  let : CountablyMetacompactSpace (OmegaOne ⊕ PortBouquet.Other (port hCH)) :=
    countablyMetacompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact PortAdjunction.countablyMetacompactSpace (closed_ports hCH)

/-- The bouquet is not paracompact: `ω₁` is a closed subspace, and it is countably compact but
not compact. -/
theorem not_paracompactSpace : ¬ParacompactSpace (Ordinal hCH) := fun _ ↦
  let _ : ParacompactSpace OmegaOne := (embedding hCH OmegaOne).paracompactSpace
  OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

end Ordinal

end TopologyByExample.CHBouquet

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HeIdeal
section _Consolidated_002

/-!
# Slaloms controlling the ranks in a locally compact Scott space

We adapt Lemma 3.1 of Zhengmao He's *A locally compact dcpo is not
Scott sober*. Instead of covers by compact subsets of Cantor space,
we use eventual membership in finite sets of letters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

/-- Alphabet at the indicated coordinate. -/
abbrev Letter (k : ℕ) := Fin (2 ^ (k+1))

/-- The product of the alphabets. -/
abbrev Path := ∀ k, Letter k

/-- A sequence of finite coordinate sets. -/
abbrev Mask := ∀ k, Finset (Letter k)

/-- Membership throughout a tail. -/
def Catches (M : Mask) (x : Path) := ∀ᶠ k in atTop, x k ∈ M k

/-- The sets covered at every width by a countable sequence of masks. -/
def Small (A : Set Path) : Prop :=
  ∀ n : ℕ, ∃ M : ℕ → Mask, (∀ j k, (M j k).card ≤ 2 ^ (k / (n+1))) ∧
    ∀ x ∈ A, ∃ j, Catches (M j) x

private theorem small_one (x : Path) : Small {x} := by
  intro n
  refine ⟨fun _ k ↦ {x k}, fun j k ↦ ?_, ?_⟩
  · rw [Finset.card_singleton]
    exact Nat.one_le_two_pow
  · rintro _ rfl
    exact ⟨0, Eventually.of_forall fun _ ↦ Finset.mem_singleton_self _⟩

private theorem small_seq {A : ℕ → Set Path} (ha : ∀ i, Small (A i)) :
    Small (⋃ i, A i) := by
  intro n
  choose M hsize hcat using fun i ↦ ha i n
  let e := Nat.pairEquiv
  refine ⟨fun j ↦ M (e.symm j).1 (e.symm j).2, fun j ↦ hsize _ _, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := hcat i x hi
  exact ⟨e (i,j), by simpa using hj⟩

private theorem not_small : ¬Small univ := by
  intro h
  obtain ⟨M, hM, hc⟩ := h 0
  have chooseLetter (k : ℕ) : ∃ l : Letter k, l ∉ M (Nat.unpair k).1 k := by
    have hlt : (M (Nat.unpair k).1 k).card < (Finset.univ : Finset (Letter k)).card := by
      simpa [Letter] using (hM (Nat.unpair k).1 k).trans_lt
        (show 2 ^ (k / 1) < 2 ^ (k+1) by simp [pow_succ])
    obtain ⟨l, _, hl⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
    exact ⟨l, hl⟩
  choose x hx using chooseLetter
  obtain ⟨j, hj⟩ := hc x trivial
  obtain ⟨k, hk⟩ := eventually_atTop.mp hj
  exact hx (Nat.pair j k) (by simpa using hk _ (Nat.right_le_pair j k))

/-- The additivity of the covering ideal. -/
def κ : Cardinal.{0} :=
  sInf {k | ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧ ¬Small (⋃₀ S) ∧ #S = k}

private theorem minimum : ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧
    ¬Small (⋃₀ S) ∧ #S = κ := by
  change κ ∈ {k | ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧ ¬Small (⋃₀ S) ∧ #S = k}
  refine csInf_mem ⟨_, range (fun x : Path ↦ ({x} : Set Path)), ?_, ?_, rfl⟩
  · rintro _ ⟨x,rfl⟩
    exact small_one x
  · rw [show ⋃₀ range (fun x : Path ↦ ({x} : Set Path)) = univ from
      eq_univ_of_forall fun x ↦ ⟨_, mem_range_self x, rfl⟩]
    exact not_small


private theorem small_empty : Small ∅ :=
  fun _ ↦ ⟨fun _ _ ↦ ∅, fun _ _ ↦ by simp, fun _ hx ↦ hx.elim⟩

/-- Uncountably many stages are required. -/
theorem uncountable_κ : ℵ₀ < κ := by
  obtain ⟨S, hs, hn, he⟩ := minimum
  rw [← he]
  by_contra! hc
  have hne : S.Nonempty := by
    by_contra! h
    exact hn (by rw [h, sUnion_empty]; exact small_empty)
  obtain ⟨A,rfl⟩ := (le_aleph0_iff_set_countable.mp hc).exists_eq_range hne
  rw [sUnion_range] at hn
  exact hn (small_seq fun i ↦ hs _ (mem_range_self i))

/-- An ordinal indexing the stages. -/
abbrev Rank := κ.ord.ToType

/-- There are exactly κ ranks. -/
theorem card_rank : #Rank = κ := mk_ord_toType _

instance : Nonempty Rank := Cardinal.mk_ne_zero_iff.mp
  (card_rank.symm ▸ (aleph0_pos.trans uncountable_κ).ne')

private theorem closed_initial (a : Rank) : #(Iic a) < κ := by
  have hi : #(Iio a) < κ := by
    have he : Cardinal.ord #Rank = typeLT Rank := by
      rw [card_rank, Ordinal.type_toType]
    simpa only [card_rank] using Cardinal.mk_Iio_lt a he
  have he : Iic a = insert a (Iio a) := by
    ext b
    change b ≤ a ↔ b = a ∨ b < a
    exact le_iff_eq_or_lt
  rw [he, mk_insert (by simp : a ∉ Iio a)]
  exact Cardinal.add_lt_of_lt uncountable_κ.le hi (one_lt_aleph0.trans uncountable_κ)

/-- Nested small sets with non-small union. -/
theorem hierarchy : ∃ G : Rank → Set Path,
    Monotone G ∧ (∀ a, Small (G a)) ∧ ¬Small (⋃ a, G a) := by
  obtain ⟨S, hs, hn, he⟩ := minimum
  let e := Classical.choice (Cardinal.eq.mp (card_rank.trans he.symm))
  let H := fun a ↦ (e a).val
  let G := fun a ↦ ⋃₀ (H '' Iic a)
  have hmono : Monotone G := fun _ _ h ↦ sUnion_mono (image_mono (Iic_subset_Iic.mpr h))
  refine ⟨G,hmono,fun a ↦ ?_,fun h ↦ hn ?_⟩
  · by_contra hb
    have hle : κ ≤ #(H '' Iic a) := by
      unfold κ
      refine csInf_le' ⟨H '' Iic a, ?_, hb, rfl⟩
      rintro _ ⟨b,_,rfl⟩
      exact hs _ (e b).property
    exact (closed_initial a).not_ge (hle.trans mk_image_le)
  · have heq : ⋃ a, G a = ⋃₀ S := by
      ext x
      simp only [G, mem_iUnion, mem_sUnion, mem_image, mem_Iic]
      constructor
      · rintro ⟨a,_,⟨b,_,rfl⟩,hx⟩
        exact ⟨_,(e b).property,hx⟩
      · rintro ⟨A,hA,hx⟩
        obtain ⟨a,ha⟩ := e.surjective ⟨A,hA⟩
        exact ⟨a,A,⟨a,le_rfl,by simp [H,ha]⟩,hx⟩
    rwa [heq] at h

/-- The small sets attached to the ranks. -/
def family := hierarchy.choose

/-- Every initial segment is small. -/
theorem small_family (a) : Small (family a) := hierarchy.choose_spec.2.1 a

/-- The sets increase with rank. -/
theorem mono_family : Monotone family := hierarchy.choose_spec.1

/-- Countably many ranks admit a strict common bound. -/
theorem later (s : ℕ → Rank) : ∃ a, ∀ n, s n < a := by
  by_contra! h
  have he : (⋃ n, family (s n)) = ⋃ a, family a := by
    refine le_antisymm (iUnion_mono' fun n ↦ ⟨s n, subset_rfl⟩) ?_
    exact iUnion_mono' fun a ↦ (h a).imp fun _ hn ↦ mono_family hn
  have hu := small_seq fun i ↦ small_family (s i)
  rw [he] at hu
  exact hierarchy.choose_spec.2.2 hu

/-- One positive width exponent rules out capture of the whole hierarchy. -/
theorem obstruction : ∃ d : ℕ, ∀ M : ℕ → Mask,
    (∀ j k, (M j k).card ≤ 2 ^ (k / (d+1))) →
    ∃ a, ∃ x ∈ family a, ∀ j, ¬Catches (M j) x := by
  by_contra! h
  apply hierarchy.choose_spec.2.2
  intro n
  obtain ⟨M, hw, hc⟩ := h n
  refine ⟨M, hw, ?_⟩
  intro x hx
  obtain ⟨a,ha⟩ := mem_iUnion.mp hx
  exact hc a x ha

end TopologyByExample.He

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HeControl
section _Consolidated_003

/-!
# The trace bounds in He's dcpo

The two width exponents at each rational height leave room for passing
to convergent sequences of arrays of finite sets. We put finitely many
entries at each weight, without any compatibility conditions on prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

/-- The exponent supplied by the obstruction. -/
def δ : ℝ := 1 / ((obstruction.choose : ℝ) + 1)

theorem δ_pos : 0 < δ := by unfold δ; positivity

/-- A small fixed positive exponent. -/
def ε := δ / 4

theorem ε_pos : 0 < ε := by unfold ε; linarith [δ_pos]

/-- An order embedding choosing two exponents at each height. -/
def pair : (ℚᵒᵈ ×ₗ Bool) ↪o Set.Ioo (2 * ε) δ := by
  have h : 2 * ε < δ := by unfold ε; linarith [δ_pos]
  have : Nontrivial (Set.Ioo (2 * ε) δ) := by
    obtain ⟨a,ha,ha'⟩ := exists_between h
    obtain ⟨b,hb,hb'⟩ := exists_between ha'
    exact ⟨⟨⟨a,ha,ha'⟩,⟨b,ha.trans hb,hb'⟩,fun he ↦ hb.ne (congrArg Subtype.val he)⟩⟩
  have : Countable ℚᵒᵈ := inferInstanceAs (Countable ℚ)
  have : Countable (ℚᵒᵈ ×ₗ Bool) :=
    Function.Injective.countable (f := ofLex) ofLex.injective
  exact Classical.choice (Order.embedding_from_countable_to_dense _ _)

/-- The width for parameter points of height s. -/
def p (s : ℚ) : ℝ := pair (toLex (OrderDual.toDual s,false))

/-- The width bound on full upper cones. -/
def u (s : ℚ) : ℝ := pair (toLex (OrderDual.toDual s,true))

theorem p_low (s : ℚ) : 2 * ε < p s := (pair _).property.1

theorem p_lt (s : ℚ) : p s < u s := by
  apply Subtype.coe_lt_coe.mpr
  apply pair.strictMono
  exact Prod.Lex.right _ (by decide)

theorem u_lt (s : ℚ) : u s < δ := (pair _).property.2

theorem gap {s t : ℚ} (hst : s < t) : u t < p s := by
  apply Subtype.coe_lt_coe.mpr
  apply pair.strictMono
  exact Prod.Lex.left _ _ hst

/-- An entry is indexed by the height, the mask number and the finite alphabet. -/
abbrev Coord := ℚ × ℕ × ℕ

/-- An array of finite subsets. -/
abbrev Data := ∀ i : Coord, Finset (Letter i.2.2)

/-- The width allowed at exponent r and weight m. -/
def width (r : ℝ) (m : ℕ) : ℕ := 2 ^ ⌊r * m⌋₊

theorem width_mono {r s : ℝ} (hrs : r ≤ s) (m : ℕ) : width r m ≤ width s m :=
  Nat.pow_le_pow_right (by decide)
    (Nat.floor_mono (mul_le_mul_of_nonneg_right hrs (Nat.cast_nonneg _)))

theorem width_mul {r s : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (m : ℕ) :
    width r m * width s m ≤ width (r+s) m := by
  unfold width
  rw [← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  apply Nat.le_floor
  rw [Nat.cast_add, add_mul]
  exact add_le_add (Nat.floor_le (mul_nonneg hr (Nat.cast_nonneg _)))
    (Nat.floor_le (mul_nonneg hs (Nat.cast_nonneg _)))


/-- The weight eventually agrees with the alphabet index on each fixed mask. -/
def weight (i : Coord) :=
  max (⌈2 / ε⌉₊ + Encodable.encode (i.1,i.2.1)) i.2.2

theorem finite_weight (n : ℕ) : {i | weight i ≤ n}.Finite := by
  refine Set.Finite.of_injOn (f := fun i : Coord ↦ (Encodable.encode (i.1,i.2.1),i.2.2))
    (t := Iic n ×ˢ Iic n) ?_ ?_ ((finite_Iic _).prod (finite_Iic _))
  · intro i hi
    change weight i ≤ n at hi
    change Encodable.encode (i.1,i.2.1) ≤ n ∧ i.2.2 ≤ n
    exact ⟨(Nat.le_add_left _ _).trans (le_of_max_le_left hi), le_of_max_le_right hi⟩
  · rintro ⟨q,j,k⟩ _ ⟨q',j',k'⟩ _ he
    obtain ⟨he,he'⟩ := Prod.mk.inj he
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj (Encodable.encode_injective he)
    exact congrArg (fun l ↦ (q,j,l)) he'

theorem margin (s : ℚ) (i : Coord) :
    4 * width ε (weight i) ≤ width (p s) (weight i) := by
  have hw : ⌈2 / ε⌉₊ ≤ weight i :=
    (Nat.le_add_right _ _).trans (le_max_left _ _)
  have hle : 2 / ε ≤ (weight i : ℝ) :=
    (Nat.le_ceil _).trans (Nat.cast_le.mpr hw)
  have he : 2 ≤ ⌊ε * (weight i : ℝ)⌋₊ :=
    Nat.le_floor (by simpa [mul_comm] using (div_le_iff₀ ε_pos).mp hle)
  have h4 : 4 ≤ width ε (weight i) := Nat.pow_le_pow_right (n := 2) (by decide) he
  exact (Nat.mul_le_mul_right _ h4).trans ((width_mul ε_pos.le ε_pos.le _).trans
    (width_mono (by linarith [p_low s]) _))

/-- Each rank is labeled by countably many narrow masks. -/
theorem markers : ∃ G : Rank → ℕ → Mask,
    (∀ a j k, (G a j k).card ≤ width ε k) ∧
    ∀ a, ∀ x ∈ family a, ∃ j, Catches (G a j) x := by
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt ε_pos
  choose G hg hc using fun a ↦ small_family a n
  refine ⟨G,fun a j k ↦ (hg a j k).trans ?_,hc⟩
  apply Nat.pow_le_pow_right (by decide)
  apply Nat.le_floor
  have hd : (↑(k / (n+1)) : ℝ) ≤ 1 / (↑n + 1) * ↑k := by
    simpa [div_eq_mul_inv, mul_comm] using
      (Nat.cast_div_le (α := ℝ) (m := k) (n := n+1))
  exact hd.trans (mul_le_mul_of_nonneg_right hn.le (Nat.cast_nonneg _))

/-- Marker at a rank. -/
def Γ := markers.choose

theorem marker_le (a : Rank) (i : Coord) :
    (Γ a i.2.1 i.2.2).card ≤ width ε (weight i) := by
  refine (markers.choose_spec.1 a i.2.1 i.2.2).trans ?_
  exact Nat.pow_le_pow_right (by decide)
    (Nat.floor_mono (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (le_max_right _ _)) ε_pos.le))

/-- A parameter array is subject to the smaller bound at its height. -/
def Allowed (s : ℚ) (g : Data) := ∀ i, (g i).card ≤ width (p s) (weight i)

private theorem floor_le (k : ℕ) :
    ⌊δ * k⌋₊ ≤ k / (obstruction.choose + 1) := by
  apply (Nat.le_div_iff_mul_le (Nat.succ_pos _)).mpr
  have hh := Nat.floor_le (mul_nonneg δ_pos.le (Nat.cast_nonneg k))
  have hl : (↑⌊δ * k⌋₊ : ℝ) ≤ k / ((obstruction.choose : ℝ) + 1) := by
    simpa [δ, div_eq_mul_inv, mul_comm] using hh
  have hf := (le_div_iff₀ (by positivity : (0:ℝ) < obstruction.choose + 1)).mp hl
  exact_mod_cast hf

/-- If all markers for a rank are contained at a single height in an allowed array,
the rank is below a bound depending only on the array. -/
theorem bound {s : ℚ} {g : Data} (hg : Allowed s g) : ∃ b : Rank,
    ∀ a q, (∀ j k, Γ a j k ⊆ g (q,j,k)) → a < b := by
  let e := Encodable.encode (α := ℚ × ℕ)
  let f := Function.extend e id (fun _ ↦ (0,0))
  let M : ℕ → Mask := fun n k ↦
    if ⌈2 / ε⌉₊ + e (f n) ≤ k then g ((f n).1,(f n).2,k) else ∅
  have hw (n k) : (M n k).card ≤ 2 ^ (k / (obstruction.choose + 1)) := by
    dsimp [M]
    split
    · rename_i hk
      have h := hg ((f n).1,(f n).2,k)
      rw [show weight ((f n).1,(f n).2,k) = k from max_eq_right hk] at h
      exact h.trans ((width_mono ((p_lt s).trans (u_lt s)).le k).trans
        (Nat.pow_le_pow_right (by decide) (floor_le k)))
    · simp
  obtain ⟨b,x,hx,hbad⟩ := obstruction.choose_spec M hw
  refine ⟨b, fun a q ha ↦ ?_⟩
  by_contra! h
  obtain ⟨j,hj⟩ := markers.choose_spec.2 a x (mono_family h hx)
  apply hbad (e (q,j))
  have he : f (e (q,j)) = (q,j) := Encodable.encode_injective.extend_apply _ _ _
  filter_upwards [hj, eventually_ge_atTop (⌈2 / ε⌉₊ + e (q,j))] with k hk hge
  dsimp only [M]
  rw [he, ite_eq_left hge]
  exact ha j k hk

end TopologyByExample.He

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.HeRaw
section _Consolidated_004

/-!
# A supply of codes for the stages of He's dcpo

Each ordinal is assigned a type large enough to encode new blocks with
arbitrary prescribed upper sets in earlier stages. This only describes
the codes. The order axioms are imposed separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

private abbrev Tag (X : Type) := Set X × ℕ

private structure Block (X : Type) where
  info : Data
  height : Tag X → ℚ
  rel : Tag X → Tag X → Prop
  outward : Tag X → Set X

private def Stage : Rank → Type :=
  wellFounded_lt.fix fun a old ↦
    let X := Σ b : Iio a, old b b.property
    Block X × Tag X

private abbrev Old (a : Rank) := Σ b : Iio a, Stage b

private def e (a : Rank) : Stage a ≃ Block (Old a) × Tag (Old a) :=
  Equiv.cast (by
    conv_lhs => rw [Stage, WellFounded.fix_eq]
    rfl)

/-- A code can refer to a block and a position within it at an ordinal rank. -/
structure Raw where
  /-- The stage of the code. -/
  rk : Rank
  private code : Stage rk

namespace Raw

private def incl (a : Rank) (b : Old a) : Raw := ⟨b.1,b.2⟩

private theorem earlier {a : Rank} {p : Raw} (hp : p.rk < a) : ∃ i, incl a i = p :=
  ⟨⟨⟨_,hp⟩,p.code⟩,rfl⟩

private def elt {a : Rank} (B : Block (Old a)) (t : Tag (Old a)) : Raw :=
  ⟨a,(e a).symm (B,t)⟩

private theorem elt_inj {a : Rank} (B : Block (Old a)) : Function.Injective (elt B) := by
  intro s t h
  have he : (e a).symm (B,s) = (e a).symm (B,t) := by simpa [elt, Raw.mk.injEq] using h
  exact (Prod.mk.inj ((e a).symm.injective he)).2

/-- An array naming the block. -/
def info (p : Raw) : Data := (e p.rk p.code).1.info

/-- The height written at a code. -/
def ht (p : Raw) : ℚ := (e p.rk p.code).1.height (e p.rk p.code).2

/-- The indicated upper set may contain other entries of the same block and old codes. -/
def up (p : Raw) : Set Raw :=
  let b := (e p.rk p.code).1
  let t := (e p.rk p.code).2
  (elt b '' {s | b.rel t s}) ∪ incl p.rk '' b.outward t

private theorem up_elt {a : Rank} (B : Block (Old a)) (t : Tag (Old a)) :
    up (elt B t) = (elt B '' {s | B.rel t s}) ∪ incl a '' B.outward t := by
  dsimp only [up, elt]
  rw [Equiv.apply_symm_apply]


/-- The position of each prospective point is coded by a set of old points and a number. -/
@[expose] def FitsStage (a : Rank) (J : Type) : Prop :=
  ∃ c : J → Set Raw × ℕ, Function.Injective c ∧ ∀ i, ∀ p ∈ (c i).1, p.rk < a

/-- Every prescribed block has a copy at any stage large enough to encode it. -/
theorem realize {J : Type} (g : Data) (a : Rank) (hj : FitsStage a J) (h : J → ℚ)
    (r : J → J → Prop) (A : J → Set Raw) (ha : ∀ i, ∀ p ∈ A i, p.rk < a) :
    ∃ x : J → Raw, (∀ i, (x i).info = g) ∧ Function.Injective x ∧ (∀ i, (x i).rk = a) ∧
      (∀ i, (x i).ht = h i) ∧
      ∀ i p, p ∈ (x i).up ↔ (∃ j, r i j ∧ x j = p) ∨ p ∈ A i := by
  classical
  obtain ⟨c,hc,hca⟩ := hj
  let t : J → Tag (Old a) := fun i ↦ (incl a ⁻¹' (c i).1, (c i).2)
  have ht : Function.Injective t := by
    have he (i) : incl a '' (t i).1 = (c i).1 :=
      image_preimage_eq_of_subset fun p hp ↦ earlier (hca i p hp)
    intro i j hij
    apply hc
    exact Prod.ext (by rw [← he, ← he, hij]) (show (t i).2 = (t j).2 from congrArg Prod.snd hij)
  let B : Block (Old a) := {
    info := g
    height := Function.extend t h (fun _ ↦ 0)
    rel := Function.extend t (fun i s ↦ ∃ j, r i j ∧ t j = s) (fun _ _ ↦ False)
    outward := Function.extend t (fun i ↦ incl a ⁻¹' A i) (fun _ ↦ ∅) }
  refine ⟨fun i ↦ elt B (t i), ?_, (elt_inj B).comp ht, fun _ ↦ rfl, fun i ↦ ?_, fun i p ↦ ?_⟩
  · intro i
    dsimp only [Raw.info, elt]
    rw [Equiv.apply_symm_apply]
  · dsimp only [Raw.ht, elt]
    rw [Equiv.apply_symm_apply]
    exact ht.extend_apply h (fun _ ↦ 0) i
  · have hr : B.rel (t i) = fun s ↦ ∃ j, r i j ∧ t j = s := by
      dsimp only [B]
      rw [ht.extend_apply]
    have he : B.outward (t i) = incl a ⁻¹' A i := by
      dsimp only [B]
      rw [ht.extend_apply]
    have hs : A i ⊆ range (incl a) := fun q hq ↦ earlier (ha i q hq)
    rw [up_elt, hr, he, image_preimage_eq_of_subset hs, mem_union]
    refine or_congr ?_ Iff.rfl
    constructor
    · rintro ⟨s, ⟨j,hj,rfl⟩, rfl⟩
      exact ⟨j,hj,rfl⟩
    · rintro ⟨j,hj,rfl⟩
      exact ⟨t j, ⟨j,hj,rfl⟩, rfl⟩

end Raw

end TopologyByExample.He

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.HewittCondensedRudinArc
section _Consolidated_005

/-!
# The Hewitt base condensation over the complete arc space of Rudin's Dowker space

Applying `TopologyByExample.HewittBaseCondensation` to `TopologyByExample.RudinArcSpace` produces
a ZFC example of a nontrivial regular Hausdorff, strongly connected, locally path-connected (hence
arc-connected and locally arc-connected) space that is not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Hewitt base condensation over the complete arc space of Rudin's Dowker space. -/
abbrev HewittCondensedRudinArc : Type := HewittBaseCondensation RudinArcSpace

namespace HewittCondensedRudinArc

/-- `HewittCondensedRudinArc` is nonempty. -/
theorem nonempty : Nonempty HewittCondensedRudinArc := inferInstance

/-- `HewittCondensedRudinArc` is nontrivial. -/
theorem nontrivial : Nontrivial HewittCondensedRudinArc := inferInstance

/-- `HewittCondensedRudinArc` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton HewittCondensedRudinArc :=
  HewittBaseCondensation.not_subsingleton

/-- `HewittCondensedRudinArc` is regular. -/
theorem regularSpace : RegularSpace HewittCondensedRudinArc :=
  HewittBaseCondensation.regularSpace

/-- `HewittCondensedRudinArc` is Hausdorff. -/
theorem t2Space : T2Space HewittCondensedRudinArc :=
  HewittBaseCondensation.t2Space

/-- `HewittCondensedRudinArc` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace HewittCondensedRudinArc :=
  inferInstance

/-- `HewittCondensedRudinArc` is path preconnected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace HewittCondensedRudinArc :=
  inferInstance

/-- `HewittCondensedRudinArc` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace HewittCondensedRudinArc :=
  HewittBaseCondensation.injectivelyPathConnectedSpace

/-- `HewittCondensedRudinArc` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace HewittCondensedRudinArc :=
  HewittBaseCondensation.locallyPathConnectedSpace

/-- `HewittCondensedRudinArc` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    HewittCondensedRudinArc :=
  HewittBaseCondensation.locallyInjectivelyPathConnectedSpace

/-- `HewittCondensedRudinArc` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace HewittCondensedRudinArc :=
  HewittBaseCondensation.not_countablyMetacompactSpace_of_not
    RudinArcSpace.not_countablyMetacompactSpace

end HewittCondensedRudinArc

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.HewittStarDoubledCircle
section _Consolidated_006

/-!
# Hewitt star condensation over the doubled-sequence circle

We first build the compact, T₁, non-Hausdorff, locally path connected base space
`TopologyByExample.CircleDoubledSequence`: the unit circle `Circle` with the convergent sequence
`q n = Circle.exp (1 / (n + 4))` doubled into non-Hausdorff twins `pt (q n)` and `twin n`.

We then form `TopologyByExample.HewittStarDoubledCircle`, a Hewitt condensation over
`CircleDoubledSequence` in which every point `x ≠ base (pt (-1))` is connected to the single fixed
anchor `base (pt (-1))` by three distinct copies of the Bernstein–Niemytzki corkscrew
`TopologyByExample.BernsteinNiemytzkiCorkscrew.Space`.

* Being a condensation over the compact T₁, non-Hausdorff, locally path connected base
  `CircleDoubledSequence`, the space is T₁, non-Hausdorff, locally path connected, and countably
  metacompact.
* Every continuous real-valued function takes the same value at each point `x` and at the anchor
  `base (pt (-1))`, so the space is strongly connected.
* Because each non-anchor point has three corkscrew bridges to the anchor, any two distinct points
  have disjoint injective corkscrew arcs meeting only at the anchor, making the space arc
  connected.
* Inside the open neighbourhood `W₀` grown from the right open semicircle `Re(z) > 0` (which
  excludes the anchor `pt (-1)`), every point `base (pt p_s)` with `p_s` off the doubled sequence
  separates `W₀` into pieces above and below `Im(p_s)` plus open corkscrew tails rooted at
  `base (pt p_s)`. Consequently, no injective path in `W₀` can join `base (pt (q n))` to
  `base (twin n)`, so the space is not locally arc connected at `base (pt 1)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample

/-! ### The doubled-sequence circle -/

/-- The unit circle with a convergent sequence `Circle.exp (1 / (n + 4))` doubled into
non-Hausdorff twin pairs. -/
inductive CircleDoubledSequence : Type where
  /-- A point on the circle. -/
  | pt (z : Circle)
  /-- The twin copy of `Circle.exp (1 / (n + 4))`. -/
  | twin (n : ℕ)

namespace CircleDoubledSequence

/-- The `n`-th angle `1 / (n + 4)` converging to `0`. -/
def seqAngle (n : ℕ) : ℝ :=
  1 / ((n : ℝ) + 4)

/-- The `n`-th doubled point `Circle.exp (1 / (n + 4))` on the unit circle. -/
def seqPt (n : ℕ) : Circle :=
  Circle.exp (seqAngle n)

/-- Projection back onto the unit circle. -/
def proj : CircleDoubledSequence → Circle
  | .pt z => z
  | .twin n => seqPt n

private theorem seqAngle_pos (n : ℕ) : 0 < seqAngle n := by
  dsimp only [seqAngle]
  positivity

private theorem seqAngle_le_quarter (n : ℕ) : seqAngle n ≤ 1 / 4 := by
  dsimp only [seqAngle]
  apply one_div_le_one_div_of_le (by norm_num)
  linarith

private theorem seqAngle_mem_Icc (n : ℕ) : seqAngle n ∈ Icc (0 : ℝ) 1 :=
  ⟨(seqAngle_pos n).le, (seqAngle_le_quarter n).trans (by norm_num)⟩

private theorem seqPt_injective : Function.Injective seqPt := by
  intro m n h
  have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
  have heq := Circle.exp_injOn_Icc hlt (seqAngle_mem_Icc m) (seqAngle_mem_Icc n) h
  dsimp only [seqAngle] at heq
  have hm : (0 : ℝ) < (m : ℝ) + 4 := by positivity
  have hn : (0 : ℝ) < (n : ℝ) + 4 := by positivity
  have hcast : (m : ℝ) + 4 = (n : ℝ) + 4 := by
    have := congrArg Inv.inv heq
    simpa [one_div] using this
  exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)

private theorem seqPt_ne_one (n : ℕ) : seqPt n ≠ 1 := by
  intro h
  have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h1 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp
  have heq := Circle.exp_injOn_Icc hlt (seqAngle_mem_Icc n) h0 (h.trans h1.symm)
  exact (seqAngle_pos n).ne' heq

private theorem coe_exp_re (θ : ℝ) : (Circle.exp θ : ℂ).re = Real.cos θ := by
  rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re]

private theorem coe_exp_im (θ : ℝ) : (Circle.exp θ : ℂ).im = Real.sin θ := by
  rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im]

private theorem circle_dist_eq (z w : Circle) : dist z w = ‖(z : ℂ) - (w : ℂ)‖ :=
  dist_eq_norm (z : ℂ) (w : ℂ)

private theorem seqPt_re_pos (n : ℕ) : 0 < (seqPt n : ℂ).re := by
  rw [seqPt, coe_exp_re]
  apply Real.cos_pos_of_mem_Ioo
  have hpi : (1 : ℝ) / 4 < Real.pi / 2 := by linarith [Real.two_le_pi]
  exact ⟨by linarith [seqAngle_pos n], (seqAngle_le_quarter n).trans_lt hpi⟩

private theorem seqPt_tendsto_one : Tendsto seqPt atTop (𝓝 (1 : Circle)) := by
  have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 4) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
  have hang : Tendsto seqAngle atTop (𝓝 0) := by
    have hinv : Tendsto (fun n : ℕ ↦ ((n : ℝ) + 4)⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp h1
    have hfun : seqAngle = fun n : ℕ ↦ ((n : ℝ) + 4)⁻¹ := funext fun n ↦ one_div _
    rw [hfun]
    exact hinv
  have hcont : Continuous Circle.exp := Circle.exp.continuous
  have h0 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp
  rw [← h0]
  exact (hcont.tendsto 0).comp hang

/-- Topology on `CircleDoubledSequence`: points outside the doubled sequence inherit circle
neighbourhoods, while `pt (seqPt n)` and `twin n` each take punctured circle neighbourhoods
excluding their twin. -/
instance instTopologicalSpace : TopologicalSpace CircleDoubledSequence where
  IsOpen U :=
    (∀ z : Circle, pt z ∈ U →
      ∃ ε > 0, ∀ y : CircleDoubledSequence,
        dist (proj y) z < ε → (∀ n, z = seqPt n → y ≠ twin n) → y ∈ U) ∧
    (∀ n : ℕ, twin n ∈ U →
      ∃ ε > 0, ∀ y : CircleDoubledSequence,
        dist (proj y) (seqPt n) < ε → y ≠ pt (seqPt n) → y ∈ U)
  isOpen_univ :=
    ⟨fun _ _ ↦ ⟨1, zero_lt_one, fun _ _ _ ↦ mem_univ _⟩,
     fun _ _ ↦ ⟨1, zero_lt_one, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨ε₁, hε₁, hs₁⟩ := h₁.1 z hz.1
      obtain ⟨ε₂, hε₂, hs₂⟩ := h₂.1 z hz.2
      exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y hy hne ↦
        ⟨hs₁ y (lt_of_lt_of_le hy (min_le_left _ _)) hne,
         hs₂ y (lt_of_lt_of_le hy (min_le_right _ _)) hne⟩⟩
    · obtain ⟨ε₁, hε₁, hs₁⟩ := h₁.2 n hn.1
      obtain ⟨ε₂, hε₂, hs₂⟩ := h₂.2 n hn.2
      exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y hy hne ↦
        ⟨hs₁ y (lt_of_lt_of_le hy (min_le_left _ _)) hne,
         hs₂ y (lt_of_lt_of_le hy (min_le_right _ _)) hne⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun z ⟨U, hUS, hzU⟩ ↦ ?_, fun n ⟨U, hUS, hnU⟩ ↦ ?_⟩
    · obtain ⟨ε, hε, hs⟩ := (hS U hUS).1 z hzU
      exact ⟨ε, hε, fun y hy hne ↦ ⟨U, hUS, hs y hy hne⟩⟩
    · obtain ⟨ε, hε, hs⟩ := (hS U hUS).2 n hnU
      exact ⟨ε, hε, fun y hy hne ↦ ⟨U, hUS, hs y hy hne⟩⟩

theorem isOpen_iff {U : Set CircleDoubledSequence} :
    IsOpen U ↔
      (∀ z : Circle, pt z ∈ U →
        ∃ ε > 0, ∀ y : CircleDoubledSequence,
          dist (proj y) z < ε → (∀ n, z = seqPt n → y ≠ twin n) → y ∈ U) ∧
      (∀ n : ℕ, twin n ∈ U →
        ∃ ε > 0, ∀ y : CircleDoubledSequence,
          dist (proj y) (seqPt n) < ε → y ≠ pt (seqPt n) → y ∈ U) :=
  Iff.rfl

instance : Nonempty CircleDoubledSequence := ⟨pt 1⟩

instance : Nontrivial CircleDoubledSequence := ⟨⟨pt 1, twin 0, fun h ↦ by cases h⟩⟩

/-- The projection to the unit circle is continuous. -/
theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro V hV
  refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV z hz
    exact ⟨ε, hε, fun y hy _ ↦ hball hy⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV (seqPt n) hn
    exact ⟨ε, hε, fun y hy _ ↦ hball hy⟩

/-- The canonical inclusion `Circle → CircleDoubledSequence` is continuous. -/
theorem continuous_pt : Continuous pt := by
  rw [continuous_def]
  intro U hU
  rw [Metric.isOpen_iff]
  intro z hz
  obtain ⟨ε, hε, hs⟩ := hU.1 z hz
  refine ⟨ε, hε, fun w hw ↦ hs (pt w) hw fun n _ hEq ↦ by cases hEq⟩

/-- `CircleDoubledSequence` is T₁. -/
instance t1Space : T1Space CircleDoubledSequence := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  cases x with
  | pt z₀ =>
    refine ⟨fun z hz ↦ ?_, fun n _ ↦ ?_⟩
    · have hne : z ≠ z₀ := fun h ↦ hz (congrArg pt h)
      refine ⟨dist z z₀, dist_pos.mpr hne, fun y hy _ hEq ↦ ?_⟩
      subst hEq
      simp [proj, dist_comm] at hy
    · by_cases hEq : seqPt n = z₀
      · refine ⟨1, zero_lt_one, fun y _ hne hpt ↦ hne (hpt.trans (congrArg pt hEq.symm))⟩
      · refine ⟨dist (seqPt n) z₀, dist_pos.mpr hEq, fun y hy _ hpt ↦ ?_⟩
        subst hpt
        simp [proj, dist_comm] at hy
  | twin n₀ =>
    refine ⟨fun z _ ↦ ?_, fun n hn ↦ ?_⟩
    · by_cases hEq : z = seqPt n₀
      · exact ⟨1, zero_lt_one, fun y _ hne ↦ hne n₀ hEq⟩
      · refine ⟨dist z (seqPt n₀), dist_pos.mpr hEq, fun y hy _ htw ↦ ?_⟩
        subst htw
        simp [proj, dist_comm] at hy
    · have hne : n ≠ n₀ := fun h ↦ hn (congrArg twin h)
      have hqne : seqPt n ≠ seqPt n₀ := seqPt_injective.ne hne
      refine ⟨dist (seqPt n) (seqPt n₀), dist_pos.mpr hqne, fun y hy _ htw ↦ ?_⟩
      subst htw
      simp [proj, dist_comm] at hy

/-- `CircleDoubledSequence` is not Hausdorff: `pt (seqPt 0)` and `twin 0` have no disjoint open
neighbourhoods. -/
theorem not_t2Space : ¬T2Space CircleDoubledSequence := by
  intro h
  have hne : pt (seqPt 0) ≠ twin 0 := fun hEq ↦ by cases hEq
  obtain ⟨U, V, hU, hV, hptU, htwV, hdisj⟩ := t2_separation hne
  obtain ⟨ε₁, hε₁, hs₁⟩ := hU.1 (seqPt 0) hptU
  obtain ⟨ε₂, hε₂, hs₂⟩ := hV.2 0 htwV
  let ε : ℝ := min ε₁ ε₂
  have hε : 0 < ε := lt_min hε₁ hε₂
  have hcont : ContinuousAt Circle.exp (seqAngle 0) := Circle.exp.continuous.continuousAt
  obtain ⟨δ, hδ, hball⟩ := Metric.continuousAt_iff.mp hcont ε hε
  let t : ℝ := min (δ / 2) (1 / 2)
  have ht_pos : 0 < t := lt_min (half_pos hδ) (by norm_num)
  have ht_lt_δ : t < δ := (min_le_left _ _).trans_lt (half_lt_self hδ)
  have ht_le_half : t ≤ 1 / 2 := min_le_right _ _
  let z : Circle := Circle.exp (seqAngle 0 + t)
  have hz_dist : dist z (seqPt 0) < ε := by
    apply hball
    rw [Real.dist_eq, add_sub_cancel_left, abs_of_pos ht_pos]
    exact ht_lt_δ
  have hz_ne : z ≠ seqPt 0 := by
    intro hEq
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hmem : seqAngle 0 + t ∈ Icc (0 : ℝ) 1 :=
      ⟨by linarith [seqAngle_pos 0], by linarith [seqAngle_le_quarter 0]⟩
    have hteq := Circle.exp_injOn_Icc hlt hmem (seqAngle_mem_Icc 0) hEq
    linarith
  have hzU : pt z ∈ U :=
    hs₁ (pt z) (lt_of_lt_of_le hz_dist (min_le_left _ _)) fun _ _ hEq ↦ by cases hEq
  have hzV : pt z ∈ V :=
    hs₂ (pt z) (lt_of_lt_of_le hz_dist (min_le_right _ _)) fun hEq ↦ hz_ne (pt.inj hEq)
  exact hdisj.le_bot ⟨hzU, hzV⟩

/-- `CircleDoubledSequence` is compact. -/
instance compactSpace : CompactSpace CircleDoubledSequence := by
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ (pt 1)))
  obtain ⟨ε, hε, hs₀⟩ := (hUo i₀).1 1 hi₀
  have hev : ∀ᶠ n in atTop, dist (seqPt n) 1 < ε :=
    Metric.tendsto_nhds.mp seqPt_tendsto_one ε hε
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  have htwin_ge : ∀ n ≥ N, twin n ∈ U i₀ := fun n hn ↦
    hs₀ (twin n) (hN n hn) fun m hm ↦ (seqPt_ne_one m hm.symm).elim
  have hpt_comp : IsCompact (range pt) := by
    rw [← image_univ]
    exact isCompact_univ.image continuous_pt
  obtain ⟨s₁, hs₁⟩ := hpt_comp.elim_finite_subcover U hUo (fun _ _ ↦ hcov (mem_univ _))
  have hfin_comp : IsCompact (twin '' {n : ℕ | n < N}) :=
    ((Set.finite_lt_nat N).image twin).isCompact
  obtain ⟨s₂, hs₂⟩ := hfin_comp.elim_finite_subcover U hUo (fun _ _ ↦ hcov (mem_univ _))
  classical
  refine ⟨insert i₀ (s₁ ∪ s₂), fun x _ ↦ ?_⟩
  cases x with
  | pt z =>
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hs₁ ⟨z, rfl⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem (Finset.mem_union_left _ hi), hzi⟩
  | twin n =>
    by_cases hn : n < N
    · obtain ⟨i, hi, hni⟩ := mem_iUnion₂.mp (hs₂ ⟨n, hn, rfl⟩)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem (Finset.mem_union_right _ hi), hni⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, htwin_ge n (not_lt.mp hn)⟩

/-! ### Geodesic parametrization of small balls on `Circle` and local path connectedness -/

/-- Local angular coordinate of `z` around `z₀` on the unit circle. -/
private def localAng (z₀ z : Circle) : ℝ :=
  Real.arcsin ((z₀⁻¹ * z : Circle) : ℂ).im

private theorem norm_sub_one_sq (w : Circle) :
    ‖(w : ℂ) - 1‖ ^ 2 = 2 - 2 * (w : ℂ).re := by
  have hunit : (w : ℂ).re ^ 2 + (w : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (w : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have hsq : ‖(w : ℂ) - 1‖ ^ 2 = Complex.normSq ((w : ℂ) - 1) :=
    (Complex.normSq_eq_norm_sq ((w : ℂ) - 1)).symm
  rw [hsq, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.one_re, Complex.sub_im, Complex.one_im, sub_zero]
  nlinarith

private theorem dist_mul_exp_self (z₀ : Circle) (θ : ℝ) :
    dist (z₀ * Circle.exp θ) z₀ ^ 2 = 2 - 2 * Real.cos θ := by
  have hdist : dist (z₀ * Circle.exp θ) z₀ = ‖(Circle.exp θ : ℂ) - 1‖ := by
    rw [circle_dist_eq, Circle.coe_mul]
    have hfac : (z₀ : ℂ) * (Circle.exp θ : ℂ) - (z₀ : ℂ) =
        (z₀ : ℂ) * ((Circle.exp θ : ℂ) - 1) := by ring
    rw [hfac, norm_mul, Circle.norm_coe, one_mul]
  rw [hdist, norm_sub_one_sq, coe_exp_re]

private theorem dist_eq_norm_inv_mul_sub_one (z₀ z : Circle) :
    dist z z₀ = ‖((z₀⁻¹ * z : Circle) : ℂ) - 1‖ := by
  rw [circle_dist_eq, Circle.coe_mul, Circle.coe_inv_eq_conj]
  have hfac : (z : ℂ) - (z₀ : ℂ) =
      (z₀ : ℂ) * (starRingEnd ℂ (z₀ : ℂ) * (z : ℂ) - 1) := by
    have hzz : (z₀ : ℂ) * starRingEnd ℂ (z₀ : ℂ) = 1 := by
      rw [mul_comm, Complex.conj_mul', Circle.norm_coe]
      norm_num
    linear_combination (z : ℂ) * hzz.symm
  rw [hfac, norm_mul, Circle.norm_coe, one_mul]

private theorem mul_exp_localAng {z₀ z : Circle} (hz : dist z z₀ < 1) :
    z₀ * Circle.exp (localAng z₀ z) = z := by
  let w : Circle := z₀⁻¹ * z
  have hdw : ‖(w : ℂ) - 1‖ < 1 := (dist_eq_norm_inv_mul_sub_one z₀ z) ▸ hz
  have hre_pos : 0 < (w : ℂ).re := by
    have hsq := norm_sub_one_sq w
    have hlt : ‖(w : ℂ) - 1‖ ^ 2 < 1 := by nlinarith [norm_nonneg ((w : ℂ) - 1)]
    linarith
  have hunit : (w : ℂ).re ^ 2 + (w : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (w : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have him_le : |(w : ℂ).im| ≤ 1 := by
    rw [abs_le]
    constructor <;> nlinarith
  have hcos : Real.cos (localAng z₀ z) = (w : ℂ).re := by
    change Real.cos (Real.arcsin (w : ℂ).im) = (w : ℂ).re
    rw [Real.cos_arcsin]
    have hsub : 1 - (w : ℂ).im ^ 2 = (w : ℂ).re ^ 2 := by linarith
    rw [hsub, Real.sqrt_sq hre_pos.le]
  have hsin : Real.sin (localAng z₀ z) = (w : ℂ).im := by
    change Real.sin (Real.arcsin (w : ℂ).im) = (w : ℂ).im
    exact Real.sin_arcsin (abs_le.mp him_le).1 (abs_le.mp him_le).2
  have hexp : Circle.exp (localAng z₀ z) = w := by
    apply Subtype.ext
    apply Complex.ext
    · rw [coe_exp_re]; exact hcos
    · rw [coe_exp_im]; exact hsin
  rw [hexp]
  simp [w]

private theorem abs_localAng_lt_pi_div_two {z₀ z : Circle} (hz : dist z z₀ < 1) :
    |localAng z₀ z| < Real.pi / 2 := by
  let w : Circle := z₀⁻¹ * z
  have hdw : ‖(w : ℂ) - 1‖ < 1 := (dist_eq_norm_inv_mul_sub_one z₀ z) ▸ hz
  have hre_pos : 0 < (w : ℂ).re := by
    have hsq := norm_sub_one_sq w
    have hlt : ‖(w : ℂ) - 1‖ ^ 2 < 1 := by nlinarith [norm_nonneg ((w : ℂ) - 1)]
    linarith
  have hunit : (w : ℂ).re ^ 2 + (w : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (w : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have him_lt : |(w : ℂ).im| < 1 := by
    rw [abs_lt]
    constructor <;> nlinarith
  change |Real.arcsin (w : ℂ).im| < Real.pi / 2
  rw [abs_lt]
  exact ⟨Real.neg_pi_div_two_lt_arcsin.mpr (abs_lt.mp him_lt).1,
    Real.arcsin_lt_pi_div_two.mpr (abs_lt.mp him_lt).2⟩

private theorem mul_exp_injOn {z₀ : Circle} {α β : ℝ}
    (hα : |α| < Real.pi / 2) (hβ : |β| < Real.pi / 2)
    (heq : z₀ * Circle.exp α = z₀ * Circle.exp β) : α = β := by
  have hexp : Circle.exp α = Circle.exp β := mul_left_cancel heq
  have hsin : Real.sin α = Real.sin β := by
    rw [← coe_exp_im α, ← coe_exp_im β]
    exact congrArg (fun z : Circle ↦ (z : ℂ).im) hexp
  exact Real.strictMonoOn_sin.injOn ⟨(abs_lt.mp hα).1.le, (abs_lt.mp hα).2.le⟩
    ⟨(abs_lt.mp hβ).1.le, (abs_lt.mp hβ).2.le⟩ hsin

private theorem dist_mul_exp_lt_of_abs_le {z₀ : Circle} {r α β : ℝ} (hr0 : 0 < r)
    (hβ_pi : |β| ≤ Real.pi) (hle : |α| ≤ |β|)
    (hβ : dist (z₀ * Circle.exp β) z₀ < r) : dist (z₀ * Circle.exp α) z₀ < r := by
  have hcos : Real.cos β ≤ Real.cos α := by
    rw [← Real.cos_abs α, ← Real.cos_abs β]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg α) hβ_pi hle
  have hsqα := dist_mul_exp_self z₀ α
  have hsqβ := dist_mul_exp_self z₀ β
  have hsq_lt : dist (z₀ * Circle.exp α) z₀ ^ 2 < r ^ 2 := by
    have : dist (z₀ * Circle.exp β) z₀ ^ 2 < r ^ 2 := by
      nlinarith [dist_nonneg (x := z₀ * Circle.exp β) (y := z₀)]
    linarith
  nlinarith [dist_nonneg (x := z₀ * Circle.exp α) (y := z₀)]

private theorem dist_interp_lt {z₀ z₁ z₂ : Circle} {r : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1)
    (h₁ : dist z₁ z₀ < r) (h₂ : dist z₂ z₀ < r) (t : unitInterval) :
    dist (z₀ * Circle.exp ((1 - (t : ℝ)) * localAng z₀ z₁ + (t : ℝ) * localAng z₀ z₂)) z₀ < r := by
  set α₁ := localAng z₀ z₁
  set α₂ := localAng z₀ z₂
  set θ := (1 - (t : ℝ)) * α₁ + (t : ℝ) * α₂
  have h₁' : dist z₁ z₀ < 1 := lt_of_lt_of_le h₁ hr1
  have h₂' : dist z₂ z₀ < 1 := lt_of_lt_of_le h₂ hr1
  have hα₁ := abs_localAng_lt_pi_div_two h₁'
  have hα₂ := abs_localAng_lt_pi_div_two h₂'
  have hθ_le : |θ| ≤ max |α₁| |α₂| := by
    have h1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
    have h2 : 0 ≤ (t : ℝ) := t.property.1
    calc |θ| ≤ |(1 - (t : ℝ)) * α₁| + |(t : ℝ) * α₂| := abs_add_le _ _
      _ = (1 - (t : ℝ)) * |α₁| + (t : ℝ) * |α₂| := by
          rw [abs_mul, abs_mul, abs_of_nonneg h1, abs_of_nonneg h2]
      _ ≤ (1 - (t : ℝ)) * max |α₁| |α₂| + (t : ℝ) * max |α₁| |α₂| := by
          gcongr
          · exact le_max_left _ _
          · exact le_max_right _ _
      _ = max |α₁| |α₂| := by ring
  rcases le_total |α₁| |α₂| with hle | hle
  · rw [max_eq_right hle] at hθ_le
    exact dist_mul_exp_lt_of_abs_le hr0 (by linarith [Real.pi_pos]) hθ_le
      (by rwa [mul_exp_localAng h₂'])
  · rw [max_eq_left hle] at hθ_le
    exact dist_mul_exp_lt_of_abs_le hr0 (by linarith [Real.pi_pos]) hθ_le
      (by rwa [mul_exp_localAng h₁'])

/-- A continuous path in `CircleDoubledSequence` from `twin n` to `pt z` along the short circle
arc inside a ball of radius `< 1` around `z₀`, assuming `z ≠ seqPt n`. -/
private def twinToPtPath (z₀ : Circle) (n : ℕ) (z : Circle)
    (hn : dist (seqPt n) z₀ < 1) (hz : dist z z₀ < 1) (hne : z ≠ seqPt n) :
    Path (twin n) (pt z) where
  toFun t :=
    if t = 0 then twin n
    else pt (z₀ * Circle.exp ((1 - (t : ℝ)) * localAng z₀ (seqPt n) + (t : ℝ) * localAng z₀ z))
  continuous_toFun := by
    let α₁ := localAng z₀ (seqPt n)
    let α₂ := localAng z₀ z
    have hα₁ := abs_localAng_lt_pi_div_two hn
    have hα₂ := abs_localAng_lt_pi_div_two hz
    have hα_ne : α₁ ≠ α₂ := fun hEq ↦ hne (by
      rw [← mul_exp_localAng hz, ← mul_exp_localAng hn]
      exact congrArg (fun a ↦ z₀ * Circle.exp a) hEq.symm)
    let γ : unitInterval → Circle :=
      fun t ↦ z₀ * Circle.exp ((1 - (t : ℝ)) * α₁ + (t : ℝ) * α₂)
    have hγ_cont : Continuous γ :=
      continuous_const.mul (Circle.exp.continuous.comp
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)))
    have hγ0 : γ 0 = seqPt n := by
      dsimp only [γ]
      simpa using mul_exp_localAng hn
    have hγ_ne : ∀ t : unitInterval, t ≠ 0 → γ t ≠ seqPt n := by
      intro t ht hEq
      have ht_pos : (0 : ℝ) < (t : ℝ) := lt_of_le_of_ne t.property.1 (by
        intro h0; exact ht (Subtype.ext h0.symm))
      have hθ : |(1 - (t : ℝ)) * α₁ + (t : ℝ) * α₂| < Real.pi / 2 := by
        have h1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        have h2 : 0 ≤ (t : ℝ) := t.property.1
        calc |(1 - (t : ℝ)) * α₁ + (t : ℝ) * α₂|
            ≤ |(1 - (t : ℝ)) * α₁| + |(t : ℝ) * α₂| := abs_add_le _ _
          _ = (1 - (t : ℝ)) * |α₁| + (t : ℝ) * |α₂| := by
              rw [abs_mul, abs_mul, abs_of_nonneg h1, abs_of_nonneg h2]
          _ ≤ (1 - (t : ℝ)) * max |α₁| |α₂| + (t : ℝ) * max |α₁| |α₂| := by
              gcongr
              · exact le_max_left _ _
              · exact le_max_right _ _
          _ = max |α₁| |α₂| := by ring
          _ < Real.pi / 2 := max_lt hα₁ hα₂
      have hαeq := mul_exp_injOn hθ hα₁ (hEq.trans (mul_exp_localAng hn).symm)
      have hmul : (t : ℝ) * (α₂ - α₁) = 0 := by linarith
      rcases mul_eq_zero.mp hmul with h0 | h0
      · exact ht_pos.ne' h0
      · exact hα_ne (sub_eq_zero.mp h0).symm
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht : t = 0
    · subst ht
      rw [ContinuousAt, tendsto_nhds]
      intro U hU hmem
      have htwU : twin n ∈ U := by simpa using hmem
      obtain ⟨ε, hε, hs⟩ := hU.2 n htwU
      have hpre : γ ⁻¹' Metric.ball (seqPt n) ε ∈ 𝓝 (0 : unitInterval) :=
        hγ_cont.continuousAt.preimage_mem_nhds (by
          rw [hγ0]; exact Metric.ball_mem_nhds _ hε)
      filter_upwards [hpre] with s hs_ball
      by_cases hs0 : s = 0
      · simpa [hs0] using htwU
      · change (if s = 0 then twin n else pt (γ s)) ∈ U
        simp only [hs0, ↓reduceIte]
        exact hs (pt (γ s)) hs_ball fun hEq ↦ hγ_ne s hs0 (pt.inj hEq)
    · have hopen : IsOpen ({(0 : unitInterval)}ᶜ : Set unitInterval) := isOpen_compl_singleton
      have hcont_pt : ContinuousAt (fun s : unitInterval ↦ pt (γ s)) t :=
        (continuous_pt.comp hγ_cont).continuousAt
      refine hcont_pt.congr ?_
      filter_upwards [hopen.mem_nhds ht] with s hs
      have hs0 : s ≠ 0 := hs
      change pt (γ s) = if s = 0 then twin n else pt (γ s)
      simp only [hs0, ↓reduceIte]
  source' := by simp
  target' := by
    have h10 : (1 : unitInterval) ≠ 0 := one_ne_zero
    simp only [h10, ↓reduceIte]
    have h1 : ((1 : unitInterval) : ℝ) = 1 := rfl
    rw [h1, sub_self, zero_mul, one_mul, zero_add, mul_exp_localAng hz]

private theorem twinToPtPath_apply_zero (z₀ : Circle) (n : ℕ) (z : Circle)
    (hn : dist (seqPt n) z₀ < 1) (hz : dist z z₀ < 1) (hne : z ≠ seqPt n) :
    twinToPtPath z₀ n z hn hz hne 0 = twin n :=
  (twinToPtPath z₀ n z hn hz hne).source

private theorem twinToPtPath_apply_ne (z₀ : Circle) (n : ℕ) (z : Circle)
    (hn : dist (seqPt n) z₀ < 1) (hz : dist z z₀ < 1) (hne : z ≠ seqPt n)
    {t : unitInterval} (ht : t ≠ 0) :
    twinToPtPath z₀ n z hn hz hne t =
      pt (z₀ * Circle.exp ((1 - (t : ℝ)) * localAng z₀ (seqPt n) +
        (t : ℝ) * localAng z₀ z)) := by
  change (if t = 0 then twin n else _) = _
  simp only [ht, ↓reduceIte]

/-- Every open neighbourhood of `twin n₀` contains an open path-connected neighbourhood. -/
private theorem exists_pathConnected_nhds_twin {n₀ : ℕ} {O : Set CircleDoubledSequence}
    (hO : IsOpen O) (hxO : twin n₀ ∈ O) :
    ∃ V ∈ 𝓝 (twin n₀), IsPathConnected V ∧ V ⊆ O := by
  obtain ⟨ε, hε, hs⟩ := hO.2 n₀ hxO
  let r : ℝ := min ε 1
  have hr0 : 0 < r := lt_min hε zero_lt_one
  have hr1 : r ≤ 1 := min_le_right _ _
  have hrε : r ≤ ε := min_le_left _ _
  let V : Set CircleDoubledSequence :=
    {y | dist (proj y) (seqPt n₀) < r} \ {pt (seqPt n₀)}
  have hV_open : IsOpen V :=
    (Metric.isOpen_ball.preimage continuous_proj).sdiff isClosed_singleton
  have hxV : twin n₀ ∈ V := ⟨by simpa [proj] using hr0, fun h ↦ by cases h⟩
  have hVO : V ⊆ O := fun y ⟨hyd, hyne⟩ ↦ hs y (lt_of_lt_of_le hyd hrε) hyne
  have hjoin_pt : ∀ z : Circle, pt z ∈ V → JoinedIn V (twin n₀) (pt z) := by
    intro z hz
    have hzne : z ≠ seqPt n₀ := fun h ↦ hz.2 (congrArg pt h)
    have hz_lt1 : dist z (seqPt n₀) < 1 := lt_of_lt_of_le hz.1 hr1
    let p := twinToPtPath (seqPt n₀) n₀ z (by simp) hz_lt1 hzne
    have h0 : localAng (seqPt n₀) (seqPt n₀) = 0 := by simp [localAng]
    have hαz : localAng (seqPt n₀) z ≠ 0 := fun hEq ↦ hzne (by
      have hm := mul_exp_localAng hz_lt1
      rw [hEq, Circle.exp_zero, mul_one] at hm
      exact hm.symm)
    refine ⟨p, fun t ↦ ?_⟩
    by_cases ht0 : t = 0
    · rw [ht0, twinToPtPath_apply_zero]
      exact hxV
    · rw [twinToPtPath_apply_ne _ _ _ _ _ _ ht0]
      have hself : dist (seqPt n₀) (seqPt n₀) < r := by simpa using hr0
      refine ⟨dist_interp_lt hr0 hr1 hself hz.1 t, fun hEq ↦ ?_⟩
      have hzeq : seqPt n₀ * Circle.exp ((t : ℝ) * localAng (seqPt n₀) z) =
          seqPt n₀ * Circle.exp 0 := by
        have h1' := pt.inj hEq
        rw [h0, mul_zero, zero_add] at h1'
        simpa using h1'
      have ht_pos : (0 : ℝ) < (t : ℝ) :=
        lt_of_le_of_ne t.property.1 (fun h ↦ ht0 (Subtype.ext h.symm))
      have hθ_lt : |(t : ℝ) * localAng (seqPt n₀) z| < Real.pi / 2 := by
        rw [abs_mul, abs_of_pos ht_pos]
        exact (mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans_lt
          (abs_localAng_lt_pi_div_two hz_lt1)
      have hprod0 := mul_exp_injOn hθ_lt (by rw [abs_zero]; exact Real.pi_div_two_pos) hzeq
      rcases mul_eq_zero.mp hprod0 with ht0' | hα0
      · exact ht_pos.ne' ht0'
      · exact hαz hα0
  have hV_pc : IsPathConnected V := by
    refine ⟨twin n₀, hxV, fun y hy ↦ ?_⟩
    cases y with
    | pt z => exact hjoin_pt z hy
    | twin m =>
      by_cases hm : m = n₀
      · subst hm; exact JoinedIn.refl hxV
      · set α := localAng (seqPt n₀) (seqPt m)
        have hm_lt_r : dist (seqPt m) (seqPt n₀) < r := hy.1
        have hm_lt1 : dist (seqPt m) (seqPt n₀) < 1 := lt_of_lt_of_le hm_lt_r hr1
        have hα_lt : |α| < Real.pi / 2 := abs_localAng_lt_pi_div_two hm_lt1
        have hα_ne : α ≠ 0 := fun hEq ↦ seqPt_injective.ne hm (by
          have hmul := mul_exp_localAng hm_lt1
          change seqPt n₀ * Circle.exp α = seqPt m at hmul
          rw [hEq, Circle.exp_zero, mul_one] at hmul
          exact hmul.symm)
        have hα2_lt : |α / 2| < Real.pi / 2 := by
          rw [abs_div, abs_two]
          linarith [abs_nonneg α]
        let w : Circle := seqPt n₀ * Circle.exp (α / 2)
        have hw_dist : dist w (seqPt n₀) < r := by
          have hβ_dist : dist (seqPt n₀ * Circle.exp α) (seqPt n₀) < r := by
            change dist (seqPt n₀ * Circle.exp (localAng (seqPt n₀) (seqPt m))) (seqPt n₀) < r
            rw [mul_exp_localAng hm_lt1]
            exact hm_lt_r
          exact dist_mul_exp_lt_of_abs_le hr0 (by linarith [Real.pi_pos])
            (by rw [abs_div, abs_two]; linarith [abs_nonneg α]) hβ_dist
        have hw_ne_n₀ : w ≠ seqPt n₀ := fun hEq ↦ hα_ne (by
          have h := mul_exp_injOn hα2_lt (by rw [abs_zero]; exact Real.pi_div_two_pos)
            (by rw [Circle.exp_zero, mul_one]; exact hEq)
          linarith)
        have hw_ne_m : w ≠ seqPt m := fun hEq ↦ hα_ne (by
          have h := mul_exp_injOn hα2_lt hα_lt
            (by rw [mul_exp_localAng hm_lt1]; exact hEq)
          linarith)
        have hw_ang : localAng (seqPt n₀) w = α / 2 := by
          have hw_lt1 : dist w (seqPt n₀) < 1 := lt_of_lt_of_le hw_dist hr1
          exact mul_exp_injOn (abs_localAng_lt_pi_div_two hw_lt1) hα2_lt
            (mul_exp_localAng hw_lt1)
        have hwV : pt w ∈ V := ⟨hw_dist, fun h ↦ hw_ne_n₀ (pt.inj h)⟩
        have h1 : JoinedIn V (twin n₀) (pt w) := hjoin_pt w hwV
        let q := twinToPtPath (seqPt n₀) m w hm_lt1 (lt_of_lt_of_le hw_dist hr1) hw_ne_m
        have h2 : JoinedIn V (twin m) (pt w) := by
          refine ⟨q, fun t ↦ ?_⟩
          by_cases ht0 : t = 0
          · rw [ht0, twinToPtPath_apply_zero]
            exact hy
          · rw [twinToPtPath_apply_ne _ _ _ _ _ _ ht0]
            refine ⟨dist_interp_lt hr0 hr1 hm_lt_r hw_dist t, fun hEq ↦ ?_⟩
            have hzeq : seqPt n₀ * Circle.exp ((1 - (t : ℝ)) * α + (t : ℝ) * (α / 2)) =
                seqPt n₀ * Circle.exp 0 := by
              have h1' := pt.inj hEq
              rw [hw_ang] at h1'
              simpa using h1'
            have hcoeff_pos : 0 < 1 - (t : ℝ) / 2 := by linarith [t.property.2]
            have hcoeff_le : 1 - (t : ℝ) / 2 ≤ 1 := by linarith [t.property.1]
            have hlin : (1 - (t : ℝ)) * α + (t : ℝ) * (α / 2) = (1 - (t : ℝ) / 2) * α := by ring
            have hθ_lt : |(1 - (t : ℝ)) * α + (t : ℝ) * (α / 2)| < Real.pi / 2 := by
              rw [hlin, abs_mul, abs_of_pos hcoeff_pos]
              exact (mul_le_of_le_one_left (abs_nonneg _) hcoeff_le).trans_lt hα_lt
            have h0 := mul_exp_injOn hθ_lt (by rw [abs_zero]; exact Real.pi_div_two_pos) hzeq
            rw [hlin] at h0
            rcases mul_eq_zero.mp h0 with hc | ha
            · exact hcoeff_pos.ne' hc
            · exact hα_ne ha
        exact h1.trans h2.symm
  exact ⟨V, hV_open.mem_nhds hxV, hV_pc, hVO⟩

/-- `CircleDoubledSequence` is locally path connected. -/
instance locallyPathConnectedSpace : LocallyPathConnectedSpace CircleDoubledSequence := by
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  cases x with
  | pt z₀ =>
    obtain ⟨ε, hε, hs⟩ := hO.1 z₀ hxO
    let r : ℝ := min ε 1
    have hr0 : 0 < r := lt_min hε zero_lt_one
    have hr1 : r ≤ 1 := min_le_right _ _
    have hrε : r ≤ ε := min_le_left _ _
    by_cases hseq : ∃ n, z₀ = seqPt n
    · obtain ⟨n₀, rfl⟩ := hseq
      let V : Set CircleDoubledSequence :=
        {y | dist (proj y) (seqPt n₀) < r} \ {twin n₀}
      have hV_open : IsOpen V :=
        (Metric.isOpen_ball.preimage continuous_proj).sdiff isClosed_singleton
      have hxV : pt (seqPt n₀) ∈ V := ⟨by simpa [proj] using hr0, fun h ↦ by cases h⟩
      have hVO : V ⊆ O := fun y ⟨hyd, hyne⟩ ↦
        hs y (lt_of_lt_of_le hyd hrε) fun m hm ↦ by
          have : n₀ = m := seqPt_injective hm
          subst this
          exact hyne
      have hV_pc : IsPathConnected V := by
        refine ⟨pt (seqPt n₀), hxV, fun y hy ↦ ?_⟩
        cases y with
        | pt z =>
          let γ : Path (pt (seqPt n₀)) (pt z) :=
            { toFun := fun t ↦ pt (seqPt n₀ * Circle.exp ((t : ℝ) * localAng (seqPt n₀) z))
              continuous_toFun := continuous_pt.comp (continuous_const.mul
                (Circle.exp.continuous.comp (continuous_subtypeVal.mul continuous_const)))
              source' := by simp
              target' := by
                have h1 : ((1 : unitInterval) : ℝ) = 1 := rfl
                have hz1 : dist z (seqPt n₀) < 1 := lt_of_lt_of_le hy.1 hr1
                rw [h1, one_mul, mul_exp_localAng hz1] }
          refine ⟨γ, fun t ↦ ⟨?_, fun h ↦ by cases h⟩⟩
          have h0 : localAng (seqPt n₀) (seqPt n₀) = 0 := by simp [localAng]
          have hself : dist (seqPt n₀) (seqPt n₀) < r := by simpa using hr0
          have hd := dist_interp_lt hr0 hr1 hself hy.1 t
          simpa [γ, proj, h0] using hd
        | twin m =>
          have hm_ne : m ≠ n₀ := fun h ↦ hy.2 (congrArg twin h)
          have hqne : seqPt n₀ ≠ seqPt m := seqPt_injective.ne hm_ne.symm
          let p := twinToPtPath (seqPt n₀) m (seqPt n₀)
            (lt_of_lt_of_le hy.1 hr1) (by simp) hqne
          refine ⟨p.symm, fun t ↦ ?_⟩
          set s := unitInterval.symm t
          change p s ∈ V
          by_cases hs0 : s = 0
          · rw [hs0, twinToPtPath_apply_zero]
            exact hy
          · rw [twinToPtPath_apply_ne _ _ _ _ _ _ hs0]
            refine ⟨?_, fun h ↦ by cases h⟩
            have hself : dist (seqPt n₀) (seqPt n₀) < r := by simpa using hr0
            exact dist_interp_lt hr0 hr1 hy.1 hself s
      exact ⟨V, hV_open.mem_nhds hxV, hV_pc, hVO.trans hOU⟩
    · push Not at hseq
      let V : Set CircleDoubledSequence := {y | dist (proj y) z₀ < r}
      have hV_open : IsOpen V := Metric.isOpen_ball.preimage continuous_proj
      have hxV : pt z₀ ∈ V := by simpa [V, proj] using hr0
      have hVO : V ⊆ O := fun y hyd ↦
        hs y (lt_of_lt_of_le hyd hrε) fun m hm ↦ (hseq m hm).elim
      have hV_pc : IsPathConnected V := by
        refine ⟨pt z₀, hxV, fun y hy ↦ ?_⟩
        cases y with
        | pt z =>
          let γ : Path (pt z₀) (pt z) :=
            { toFun := fun t ↦ pt (z₀ * Circle.exp ((t : ℝ) * localAng z₀ z))
              continuous_toFun := continuous_pt.comp (continuous_const.mul
                (Circle.exp.continuous.comp (continuous_subtypeVal.mul continuous_const)))
              source' := by simp
              target' := by
                have h1 : ((1 : unitInterval) : ℝ) = 1 := rfl
                have hz1 : dist z z₀ < 1 := lt_of_lt_of_le hy hr1
                rw [h1, one_mul, mul_exp_localAng hz1] }
          refine ⟨γ, fun t ↦ ?_⟩
          have h0 : localAng z₀ z₀ = 0 := by simp [localAng]
          have hself : dist z₀ z₀ < r := by simpa using hr0
          have hd := dist_interp_lt hr0 hr1 hself hy t
          simpa [V, γ, proj, h0] using hd
        | twin m =>
          let p := twinToPtPath z₀ m z₀
            (lt_of_lt_of_le hy hr1) (by simp) (hseq m)
          refine ⟨p.symm, fun t ↦ ?_⟩
          set s := unitInterval.symm t
          change p s ∈ V
          by_cases hs0 : s = 0
          · rw [hs0, twinToPtPath_apply_zero]
            exact hy
          · rw [twinToPtPath_apply_ne _ _ _ _ _ _ hs0]
            have hself : dist z₀ z₀ < r := by simpa using hr0
            exact dist_interp_lt hr0 hr1 hy hself s
      exact ⟨V, hV_open.mem_nhds hxV, hV_pc, hVO.trans hOU⟩
  | twin n₀ =>
    obtain ⟨V, hVnhds, hVpc, hVO⟩ := exists_pathConnected_nhds_twin hO hxO
    exact ⟨V, hVnhds, hVpc, hVO.trans hOU⟩

end CircleDoubledSequence

/-! ### Star Hewitt condensation over `CircleDoubledSequence` -/

namespace HewittStarDoubledCircle

open HewittBaseCondensation DoubleJones CircleDoubledSequence

/-- The anchor point `pt (-1)` in the base space `CircleDoubledSequence`, lying outside the right
open semicircle `Re(z) > 0`. -/
def anchorBase : CircleDoubledSequence :=
  .pt (-1)

/-- The non-anchor raw points of the condensation over `CircleDoubledSequence`. -/
abbrev NonAnchor :=
  {x : RawPoint CircleDoubledSequence // x ≠ .base anchorBase}

private theorem cardinal_nonAnchor : #NonAnchor = #(CircleDoubledSequence ⊕ ℝ) := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans (cardinal_rawPoint CircleDoubledSequence).le
  · exact Cardinal.mk_le_of_injective
      (f := fun i : CircleDoubledSequence ⊕ ℝ ↦
        (⟨.cork i 0 (Niemytzki.axisPt 0), fun h ↦ by cases h⟩ : NonAnchor))
      fun _ _ h ↦ by
        have := congrArg Subtype.val h
        cases this
        rfl

/-- A fixed bijection attaching three distinct Bernstein–Niemytzki corkscrew copies to every
non-anchor raw point. -/
def starEnum : (CircleDoubledSequence ⊕ ℝ) ≃ Fin 3 × NonAnchor :=
  Classical.choice (Cardinal.eq.mp (by
    have hc : 𝔠 ≤ #(CircleDoubledSequence ⊕ ℝ) :=
      Cardinal.mk_real.symm.le.trans (Cardinal.mk_le_of_injective Sum.inr_injective)
    have hinf : ℵ₀ ≤ #(CircleDoubledSequence ⊕ ℝ) :=
      Cardinal.aleph0_le_continuum.trans hc
    rw [Cardinal.mk_prod, cardinal_nonAnchor]
    simp only [Cardinal.lift_uzero]
    have h3le : #(Fin 3) ≤ #(CircleDoubledSequence ⊕ ℝ) :=
      Cardinal.mk_le_aleph0.trans hinf
    exact (Cardinal.mul_eq_right hinf h3le (Cardinal.mk_ne_zero (Fin 3))).symm))

/-- The star attachment map: every corkscrew copy `i` has upper end `.pos` attached to
`(starEnum i).2.val` and lower end `.neg` attached to `.base anchorBase`. -/
def starAttach (i : CircleDoubledSequence ⊕ ℝ) :
    RawPoint CircleDoubledSequence × RawPoint CircleDoubledSequence :=
  ((starEnum i).2.val, .base anchorBase)

end HewittStarDoubledCircle

/-- The Hewitt star condensation over the doubled-sequence circle: a T₁, non-Hausdorff, strongly
connected, arc-connected, locally path connected, non-locally-arc-connected, countably metacompact
space. -/
abbrev HewittStarDoubledCircle : Type :=
  HewittBaseCondensation.Condensed CircleDoubledSequence HewittStarDoubledCircle.starAttach

namespace HewittStarDoubledCircle

open HewittBaseCondensation DoubleJones CircleDoubledSequence

/-- The distinguished anchor point `base starAttach anchorBase`. -/
def anchorPt : HewittStarDoubledCircle :=
  base starAttach anchorBase

/-- `HewittStarDoubledCircle` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton HewittStarDoubledCircle :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- `HewittStarDoubledCircle` is T₁. -/
theorem t1Space : T1Space HewittStarDoubledCircle := inferInstance

/-- `HewittStarDoubledCircle` is not Hausdorff, since it contains `CircleDoubledSequence` as a
subspace. -/
theorem not_t2Space : ¬T2Space HewittStarDoubledCircle := by
  intro h
  exact CircleDoubledSequence.not_t2Space
    (isClosedEmbedding_base (attach := starAttach)).isEmbedding.t2Space

/-- `HewittStarDoubledCircle` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace HewittStarDoubledCircle :=
  inferInstance

/-- `HewittStarDoubledCircle` is countably metacompact, since `CircleDoubledSequence` is compact
(hence countably metacompact). -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace HewittStarDoubledCircle :=
  countablyMetacompactSpace_condensed

/-- `HewittStarDoubledCircle` is strongly connected: every non-anchor point is linked to
`anchorPt` by a Bernstein–Niemytzki corkscrew copy, on which every continuous real function agrees
at both ideal ends. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace HewittStarDoubledCircle := by
  refine ⟨fun f x y ↦ ?_⟩
  have hanchor (z : HewittStarDoubledCircle) : f z = f anchorPt := by
    by_cases hz : z = anchorPt
    · exact congrArg f hz
    · have hne : z.toRaw ≠ .base anchorBase := fun h ↦ hz (Condensed.ext h)
      let i := starEnum.symm (0, ⟨z.toRaw, hne⟩)
      have h := BernsteinNiemytzkiCorkscrew.ideal_values_eq
        (f.comp ⟨copy starAttach i, continuous_copy i⟩)
      change f (copy starAttach i .neg) = f (copy starAttach i .pos) at h
      have hneg : copy starAttach i .neg = anchorPt := rfl
      have hpos : copy starAttach i .pos = z := by
        apply Condensed.ext
        change (starAttach i).1 = z.toRaw
        simp [i, starAttach]
      rw [hneg, hpos] at h
      exact h.symm
  exact (hanchor x).trans (hanchor y).symm

/-! ### Arc connectedness via disjoint star corkscrew bridges -/

/-- A copy index `i` is clean for a point `z` if `z` is not an ordinary interior point of copy
`i`. -/
private def CleanFor (i : CircleDoubledSequence ⊕ ℝ) (z : HewittStarDoubledCircle) : Prop :=
  ∀ (k : ℤ) (w : Niemytzki), z.toRaw ≠ .cork i k w

/-- Because each non-anchor point has three distinct corkscrew copies, there is always a copy whose
interior misses any two given points `a` and `b`. -/
private theorem exists_clean_copy (z : NonAnchor) (a b : HewittStarDoubledCircle) :
    ∃ i : CircleDoubledSequence ⊕ ℝ, (starEnum i).2 = z ∧ CleanFor i a ∧ CleanFor i b := by
  classical
  let idxOf (x : HewittStarDoubledCircle) : Option (CircleDoubledSequence ⊕ ℝ) :=
    match x.toRaw with
    | .base _ => none
    | .cork j _ _ => some j
  let f : Fin 3 → CircleDoubledSequence ⊕ ℝ := fun c ↦ starEnum.symm (c, z)
  have hf_inj : Function.Injective f := fun c₁ c₂ h ↦
    congrArg Prod.fst (starEnum.symm.injective h)
  have hbad : ∃ c : Fin 3, some (f c) ≠ idxOf a ∧ some (f c) ≠ idxOf b := by
    by_contra hall
    push Not at hall
    let g : Fin 3 → Option (CircleDoubledSequence ⊕ ℝ) := fun c ↦ some (f c)
    have hg_inj : Function.Injective g := fun c₁ c₂ h ↦ hf_inj (Option.some.inj h)
    have hsub : ∀ c : Fin 3,
        g c ∈ ({idxOf a, idxOf b} : Finset (Option (CircleDoubledSequence ⊕ ℝ))) := by
      intro c
      by_cases h1 : g c = idxOf a
      · exact Finset.mem_insert.mpr (Or.inl h1)
      · exact Finset.mem_insert.mpr (Or.inr (Finset.mem_singleton.mpr (hall c h1)))
    have hcard : Fintype.card (Fin 3) ≤
        ({idxOf a, idxOf b} : Finset (Option (CircleDoubledSequence ⊕ ℝ))).card := by
      calc Fintype.card (Fin 3) = (Finset.univ.image g).card :=
            (Finset.card_image_of_injective _ hg_inj).symm
        _ ≤ ({idxOf a, idxOf b} : Finset (Option (CircleDoubledSequence ⊕ ℝ))).card :=
            Finset.card_le_card (Finset.image_subset_iff.mpr fun c _ ↦ hsub c)
    have hle2 : ({idxOf a, idxOf b} : Finset (Option (CircleDoubledSequence ⊕ ℝ))).card ≤ 2 :=
      Finset.card_le_two
    simp at hcard
    omega
  obtain ⟨c, hca, hcb⟩ := hbad
  refine ⟨f c, by simp [f], ?_, ?_⟩
  · intro k w hEq
    exact hca (by simp [idxOf, hEq])
  · intro k w hEq
    exact hcb (by simp [idxOf, hEq])

private theorem copy_injective_of_clean {i : CircleDoubledSequence ⊕ ℝ}
    (hclean : CleanFor i ⟨(starAttach i).1⟩) :
    Function.Injective (copy starAttach i) := by
  intro t₁ t₂ hEq
  cases t₁ with
  | neg =>
    cases t₂ with
    | neg => rfl
    | pos => exact ((starEnum i).2.property (congrArg Condensed.toRaw hEq).symm).elim
    | point k w =>
      have := congrArg Condensed.toRaw hEq
      cases this
  | pos =>
    cases t₂ with
    | neg => exact ((starEnum i).2.property (congrArg Condensed.toRaw hEq)).elim
    | pos => rfl
    | point k w => exact (hclean k w (congrArg Condensed.toRaw hEq)).elim
  | point k₁ w₁ =>
    cases t₂ with
    | neg =>
      have := congrArg Condensed.toRaw hEq
      cases this
    | pos => exact (hclean k₁ w₁ (congrArg Condensed.toRaw hEq).symm).elim
    | point k₂ w₂ =>
      have := congrArg Condensed.toRaw hEq
      cases this
      rfl

/-- `HewittStarDoubledCircle` is arc connected: every non-anchor point joins to `anchorPt` by an
injective corkscrew arc, and any two distinct non-anchor points choose clean copies meeting only at
`anchorPt`. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace HewittStarDoubledCircle := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hneg_pos : (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos :=
    fun h ↦ by cases h
  obtain ⟨pUp, hpUp⟩ :=
    BernsteinNiemytzkiCorkscrew.injectivelyPathConnectedSpace.exists_injective_path .neg .pos
        hneg_pos
  obtain ⟨pDown, hpDown⟩ :=
    BernsteinNiemytzkiCorkscrew.injectivelyPathConnectedSpace.exists_injective_path .pos .neg
        hneg_pos.symm
  by_cases hx : x = anchorPt
  · subst hx
    have hyne : y.toRaw ≠ .base anchorBase := fun h ↦ hxy (Condensed.ext h.symm)
    obtain ⟨i, hi, hclean_y, _⟩ := exists_clean_copy ⟨y.toRaw, hyne⟩ y y
    have hpos : copy starAttach i .pos = y :=
      Condensed.ext (show (starAttach i).1 = y.toRaw by rw [starAttach, hi])
    have hinj : Function.Injective (copy starAttach i) :=
      copy_injective_of_clean (by simpa [starAttach, hi] using hclean_y)
    let q : Path anchorPt y := (pUp.map (continuous_copy i)).cast rfl hpos.symm
    exact ⟨q, hinj.comp hpUp⟩
  · by_cases hy : y = anchorPt
    · subst hy
      have hxne : x.toRaw ≠ .base anchorBase := fun h ↦ hx (Condensed.ext h)
      obtain ⟨i, hi, hclean_x, _⟩ := exists_clean_copy ⟨x.toRaw, hxne⟩ x x
      have hpos : copy starAttach i .pos = x :=
        Condensed.ext (show (starAttach i).1 = x.toRaw by rw [starAttach, hi])
      have hinj : Function.Injective (copy starAttach i) :=
        copy_injective_of_clean (by simpa [starAttach, hi] using hclean_x)
      let q : Path x anchorPt := (pDown.map (continuous_copy i)).cast hpos.symm rfl
      exact ⟨q, hinj.comp hpDown⟩
    · have hxne : x.toRaw ≠ .base anchorBase := fun h ↦ hx (Condensed.ext h)
      have hyne : y.toRaw ≠ .base anchorBase := fun h ↦ hy (Condensed.ext h)
      obtain ⟨i₁, hi₁, hclean₁x, hclean₁y⟩ := exists_clean_copy ⟨x.toRaw, hxne⟩ x y
      obtain ⟨i₂, hi₂, hclean₂x, hclean₂y⟩ := exists_clean_copy ⟨y.toRaw, hyne⟩ x y
      have hi_ne : i₁ ≠ i₂ := fun hEq ↦ hxy (Condensed.ext (by
        have h := congrArg (fun j ↦ (starEnum j).2.val) hEq
        simpa [hi₁, hi₂] using h))
      have hpos₁ : copy starAttach i₁ .pos = x :=
        Condensed.ext (show (starAttach i₁).1 = x.toRaw by rw [starAttach, hi₁])
      have hpos₂ : copy starAttach i₂ .pos = y :=
        Condensed.ext (show (starAttach i₂).1 = y.toRaw by rw [starAttach, hi₂])
      have hinj₁ : Function.Injective (copy starAttach i₁) :=
        copy_injective_of_clean (by simpa [starAttach, hi₁] using hclean₁x)
      have hinj₂ : Function.Injective (copy starAttach i₂) :=
        copy_injective_of_clean (by simpa [starAttach, hi₂] using hclean₂y)
      let q₁ : Path x anchorPt := (pDown.map (continuous_copy i₁)).cast hpos₁.symm rfl
      let q₂ : Path anchorPt y := (pUp.map (continuous_copy i₂)).cast rfl hpos₂.symm
      have hq₁ : Function.Injective q₁ := hinj₁.comp hpDown
      have hq₂ : Function.Injective q₂ := hinj₂.comp hpUp
      have hmeet : ∀ s t : unitInterval, q₁ s = q₂ t → s = 1 ∧ t = 0 := by
        intro s t hEq
        change copy starAttach i₁ (pDown s) = copy starAttach i₂ (pUp t) at hEq
        have hboth_neg : pDown s = .neg ∧ pUp t = .neg := by
          cases h1 : pDown s with
          | neg =>
            cases h2 : pUp t with
            | neg => exact ⟨rfl, rfl⟩
            | pos =>
              rw [h1, h2, hpos₂] at hEq
              exact (hy hEq.symm).elim
            | point k w =>
              rw [h1, h2] at hEq
              have := congrArg Condensed.toRaw hEq
              cases this
          | pos =>
            cases h2 : pUp t with
            | neg =>
              rw [h1, h2, hpos₁] at hEq
              exact (hx hEq).elim
            | pos =>
              rw [h1, h2, hpos₁, hpos₂] at hEq
              exact (hxy hEq).elim
            | point k w =>
              rw [h1, h2, hpos₁] at hEq
              exact (hclean₂x k w (congrArg Condensed.toRaw hEq)).elim
          | point k₁ w₁ =>
            cases h2 : pUp t with
            | neg =>
              rw [h1, h2] at hEq
              have := congrArg Condensed.toRaw hEq
              cases this
            | pos =>
              rw [h1, h2, hpos₂] at hEq
              exact (hclean₁y k₁ w₁ (congrArg Condensed.toRaw hEq).symm).elim
            | point k₂ w₂ =>
              rw [h1, h2] at hEq
              have := congrArg Condensed.toRaw hEq
              cases this
              exact (hi_ne rfl).elim
        exact ⟨hpDown (hboth_neg.1.trans pDown.target.symm),
          hpUp (hboth_neg.2.trans pUp.source.symm)⟩
      exact ⟨q₁.trans q₂, injective_path_trans q₁ q₂ hq₁ hq₂ hmeet⟩

/-! ### Failure of local arc connectedness at `base (pt 1)` -/

/-- A fixed pair of disjoint open neighbourhoods of `.neg` and `.pos` in
`BernsteinNiemytzkiCorkscrew.Space`. -/
private def starEndTail (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space :=
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  if b then h.choose_spec.choose else h.choose

private theorem isOpen_starEndTail (b : Bool) : IsOpen (starEndTail b) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  cases b
  · exact h.choose_spec.choose_spec.1
  · exact h.choose_spec.choose_spec.2.1

private theorem disjoint_starEndTail : Disjoint (starEndTail false) (starEndTail true) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  exact h.choose_spec.choose_spec.2.2.2.2

private theorem tip_mem_starEndTail_iff (b c : Bool) : tip c ∈ starEndTail b ↔ c = b := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  have hneg : tip false ∈ starEndTail false := h.choose_spec.choose_spec.2.2.1
  have hpos : tip true ∈ starEndTail true := h.choose_spec.choose_spec.2.2.2.1
  have hdisj := disjoint_starEndTail
  cases b <;> cases c
  · simp [hneg]
  · simp [disjoint_right.mp hdisj hpos]
  · simp [disjoint_left.mp hdisj hneg]
  · simp [hpos]

/-- Expansion of a base set `V ⊆ CircleDoubledSequence` by disjoint end tails. -/
private def starTailGrow (V : Set CircleDoubledSequence) : Set HewittStarDoubledCircle :=
  grow starAttach V (fun _ ↦ ∅) (fun _ ↦ starEndTail)

private theorem isOpen_starTailGrow {V : Set CircleDoubledSequence} (hV : IsOpen V) :
    IsOpen (starTailGrow V) :=
  isOpen_grow (fun _ _ h ↦ h) (fun _ b c ↦ tip_mem_starEndTail_iff b c) hV
    (fun _ ↦ isOpen_empty) (fun _ b ↦ isOpen_starEndTail b)

private theorem mem_starTailGrow_iff {V : Set CircleDoubledSequence}
    {x : HewittStarDoubledCircle} :
    x ∈ starTailGrow V ↔ ∃ b ∈ V, x ∈ starTailGrow {b} := by
  constructor
  · intro hx
    change Reached starAttach V (fun _ ↦ ∅) (fun _ ↦ starEndTail) x at hx
    induction hx with
    | baseSeed b hb => exact ⟨b, hb, Reached.baseSeed b rfl⟩
    | corkSeed _ _ _ h => exact False.elim h
    | child i k y c _ ht ih =>
      obtain ⟨b, hb, hrb⟩ := ih
      exact ⟨b, hb, Reached.child i k y c hrb ht⟩
  · rintro ⟨b, hb, hrb⟩
    exact grow_mono (singleton_subset_iff.mpr hb) (fun _ ↦ Subset.rfl) (fun _ _ ↦ Subset.rfl) hrb

private theorem eq_of_mem_starTailGrow_singleton {b₁ b₂ : CircleDoubledSequence}
    {x : HewittStarDoubledCircle}
    (h₁ : x ∈ starTailGrow {b₁}) (h₂ : x ∈ starTailGrow {b₂}) : b₁ = b₂ := by
  change Reached starAttach {b₁} (fun _ ↦ ∅) (fun _ ↦ starEndTail) x at h₁
  induction h₁ with
  | baseSeed b hb =>
    have hb₁ : b = b₁ := hb
    cases (show Reached starAttach {b₂} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        (base starAttach b) from h₂) with
    | baseSeed _ hb₂ => exact hb₁.symm.trans hb₂
  | corkSeed _ _ _ h => exact False.elim h
  | child i k y c₁ _ ht₁ ih =>
    cases (show Reached starAttach {b₂} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        ⟨.cork i k y⟩ from h₂) with
    | corkSeed _ _ _ h => exact False.elim h
    | child _ _ _ c₂ hp₂ ht₂ =>
      have hc : c₁ = c₂ := by
        cases c₁ <;> cases c₂
        · rfl
        · exact False.elim (disjoint_left.mp disjoint_starEndTail ht₁ ht₂)
        · exact False.elim (disjoint_left.mp disjoint_starEndTail ht₂ ht₁)
        · rfl
      subst hc
      exact ih hp₂

/-- For any base point `b₀ ≠ anchorBase`, removing the root `base starAttach b₀` from
`starTailGrow {b₀}` leaves an open set of corkscrew tails in `HewittStarDoubledCircle`. -/
private theorem isOpen_starTailGrow_singleton_sdiff {b₀ : CircleDoubledSequence}
    (hb₀ : b₀ ≠ anchorBase) :
    IsOpen (starTailGrow {b₀} \ {base starAttach b₀}) := by
  classical
  let S : Set HewittStarDoubledCircle := starTailGrow {b₀} \ {base starAttach b₀}
  refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · have hpre : base starAttach ⁻¹' S = ∅ := by
      ext b
      simp only [S, preimage_sdiff, starTailGrow, preimage_base_grow, Set.mem_sdiff,
        mem_singleton_iff, mem_preimage, base_injective.eq_iff, and_not_self, mem_empty_iff_false]
    rw [hpre]
    exact isOpen_empty
  · have hanchor_not : anchor starAttach i false ∉ starTailGrow {b₀} := by
      intro hmem
      have : anchorBase ∈ base starAttach ⁻¹' starTailGrow {b₀} := hmem
      dsimp only [starTailGrow] at this
      rw [preimage_base_grow] at this
      exact hb₀ this.symm
    have hpre_grow : copy starAttach i ⁻¹' starTailGrow {b₀} =
        if anchor starAttach i true ∈ starTailGrow {b₀} then starEndTail true else ∅ := by
      dsimp only [starTailGrow]
      rw [preimage_copy_grow (S := fun _ ↦ ∅) (fun _ _ h ↦ h)
        (fun _ b c ↦ tip_mem_starEndTail_iff b c)]
      ext t
      simp only [empty_union, mem_iUnion]
      constructor
      · rintro ⟨b, hb, ht⟩
        cases b
        · exact (hanchor_not hb).elim
        · simpa [hb] using ht
      · intro ht
        by_cases hpos : anchor starAttach i true ∈
            grow starAttach {b₀} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        · simp only [hpos, ↓reduceIte] at ht
          exact ⟨true, hpos, ht⟩
        · simp only [hpos, ↓reduceIte] at ht
          exact ht.elim
    have hpre_pt : copy starAttach i ⁻¹' {base starAttach b₀} =
        if anchor starAttach i true = base starAttach b₀ then
          ({DoubleJones.Space.pos} : Set BernsteinNiemytzkiCorkscrew.Space)
        else ∅ := by
      ext t
      cases t with
      | neg =>
        simp only [mem_preimage, mem_singleton_iff]
        split_ifs
        · constructor
          · intro hEq
            exact (hb₀ (base_injective hEq).symm).elim
          · intro h; cases h
        · constructor
          · intro hEq
            exact (hb₀ (base_injective hEq).symm).elim
          · exact False.elim
      | pos =>
        change anchor starAttach i true = base starAttach b₀ ↔ _
        split_ifs with hEq
        · simp [hEq]
        · simp [hEq]
      | point k y =>
        simp only [mem_preimage, mem_singleton_iff]
        split_ifs
        · constructor
          · intro hEq
            have := congrArg Condensed.toRaw hEq
            cases this
          · intro h; cases h
        · constructor
          · intro hEq
            have := congrArg Condensed.toRaw hEq
            cases this
          · exact False.elim
    rw [preimage_sdiff, hpre_grow, hpre_pt]
    split_ifs
    · exact (isOpen_starEndTail true).sdiff isClosed_singleton
    · exact (isOpen_starEndTail true).sdiff isClosed_empty
    · exact isOpen_empty.sdiff isClosed_singleton
    · exact isOpen_empty.sdiff isClosed_empty

/-- The right open semicircle `Re(z) > 0` in `CircleDoubledSequence`. -/
private def rightSemi : Set CircleDoubledSequence :=
  {b | 0 < (proj b : ℂ).re}

private theorem isOpen_rightSemi : IsOpen rightSemi :=
  (isOpen_lt continuous_const (Complex.continuous_re.comp continuous_subtypeVal)).preimage
    continuous_proj

private theorem eq_of_re_pos_of_im_eq {z w : Circle} (hz : 0 < (z : ℂ).re) (hw : 0 < (w : ℂ).re)
    (him : (z : ℂ).im = (w : ℂ).im) : z = w := by
  have hsq₁ : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (z : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have hsq₂ : (w : ℂ).re ^ 2 + (w : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (w : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have hfac : ((z : ℂ).re - (w : ℂ).re) * ((z : ℂ).re + (w : ℂ).re) = 0 := by
    rw [him] at hsq₁
    linarith
  have hre : (z : ℂ).re = (w : ℂ).re :=
    sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_right (by linarith))
  exact Subtype.ext (Complex.ext hre him)

/-- Any continuous path inside `starTailGrow rightSemi` whose projected imaginary coordinate
crosses a value `s ∈ (-1, 1)` outside `{Im (seqPt n) | n : ℕ}` must pass through the unique base
cut-point `base starAttach (pt (Circle.exp (Real.arcsin s)))`. -/
private theorem exists_cut_point_of_cross {γ : unitInterval → HewittStarDoubledCircle}
    (hγ_cont : Continuous γ) (hγ_W₀ : ∀ t, γ t ∈ starTailGrow rightSemi)
    {r : unitInterval → CircleDoubledSequence}
    (hr_U₀ : ∀ t, r t ∈ rightSemi)
    (hr_reach : ∀ t, γ t ∈ starTailGrow {r t})
    (hr_eq : ∀ t b, γ t ∈ starTailGrow {b} → r t = b)
    {s : ℝ} (hs_lo : -1 < s) (hs_hi : s < 1) (hs_not : ∀ n : ℕ, s ≠ (seqPt n : ℂ).im)
    {a b : unitInterval} (hab : a ≤ b)
    (hcross : ((proj (r a) : ℂ).im < s ∧ s < (proj (r b) : ℂ).im) ∨
      (s < (proj (r a) : ℂ).im ∧ (proj (r b) : ℂ).im < s)) :
    ∃ t ∈ Ioo a b, γ t = base starAttach (pt (Circle.exp (Real.arcsin s))) := by
  let p_s : Circle := Circle.exp (Real.arcsin s)
  have hp_im : (p_s : ℂ).im = s := by
    rw [coe_exp_im]
    exact Real.sin_arcsin hs_lo.le hs_hi.le
  have hp_re : 0 < (p_s : ℂ).re := by
    rw [coe_exp_re, Real.cos_arcsin]
    exact Real.sqrt_pos.mpr (by nlinarith)
  have hp_notSeq : ∀ n, p_s ≠ seqPt n := fun n hEq ↦
    hs_not n (hp_im.symm.trans (congrArg (fun z : Circle ↦ (z : ℂ).im) hEq))
  have hp_ne_anchor : pt p_s ≠ anchorBase := fun hEq ↦ by
    have hre : (p_s : ℂ).re = (-1 : ℝ) := by
      have := congrArg (fun x : CircleDoubledSequence ↦ (proj x : ℂ).re) hEq
      simpa [proj, anchorBase] using this
    linarith
  let L : Set CircleDoubledSequence := {x ∈ rightSemi | (proj x : ℂ).im < s}
  let R : Set CircleDoubledSequence := {x ∈ rightSemi | s < (proj x : ℂ).im}
  have hL_open : IsOpen L :=
    isOpen_rightSemi.inter ((isOpen_lt (Complex.continuous_im.comp continuous_subtypeVal)
      continuous_const).preimage continuous_proj)
  have hR_open : IsOpen R :=
    isOpen_rightSemi.inter ((isOpen_lt continuous_const
      (Complex.continuous_im.comp continuous_subtypeVal)).preimage continuous_proj)
  let O_L : Set HewittStarDoubledCircle := starTailGrow L
  let O_R : Set HewittStarDoubledCircle := starTailGrow R
  let O_C : Set HewittStarDoubledCircle :=
    starTailGrow {pt p_s} \ {base starAttach (pt p_s)}
  have hOL_open : IsOpen O_L := isOpen_starTailGrow hL_open
  have hOR_open : IsOpen O_R := isOpen_starTailGrow hR_open
  have hOC_open : IsOpen O_C := isOpen_starTailGrow_singleton_sdiff hp_ne_anchor
  have _ := hγ_W₀
  by_contra hno
  push Not at hno
  have hne_all : ∀ t ∈ Icc a b, γ t ≠ base starAttach (pt p_s) := by
    intro t ht hEq
    have hta : t ≠ a := by
      intro h; subst h
      have hrt : r t = pt p_s := hr_eq t _ (hEq ▸ Reached.baseSeed _ rfl)
      have hgt : (proj (r t) : ℂ).im = s := by simp [hrt, proj, hp_im]
      rcases hcross with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith
    have htb : t ≠ b := by
      intro h; subst h
      have hrt : r t = pt p_s := hr_eq t _ (hEq ▸ Reached.baseSeed _ rfl)
      have hgt : (proj (r t) : ℂ).im = s := by simp [hrt, proj, hp_im]
      rcases hcross with ⟨_, h2⟩ | ⟨_, h2⟩ <;> linarith
    exact hno t ⟨lt_of_le_of_ne ht.1 hta.symm, lt_of_le_of_ne ht.2 htb⟩ hEq
  have hpart : ∀ t ∈ Icc a b, γ t ∈ O_L ∨ γ t ∈ O_R ∪ O_C := by
    intro t ht
    rcases lt_trichotomy (proj (r t) : ℂ).im s with hlt | heq | hgt
    · exact Or.inl (mem_starTailGrow_iff.mpr ⟨r t, ⟨hr_U₀ t, hlt⟩, hr_reach t⟩)
    · right; right
      have hproj_eq : proj (r t) = p_s :=
        eq_of_re_pos_of_im_eq (hr_U₀ t) hp_re (heq.trans hp_im.symm)
      have hrt_eq : r t = pt p_s := by
        cases hr : r t with
        | pt z => rw [hr] at hproj_eq; exact congrArg pt hproj_eq
        | twin m => rw [hr] at hproj_eq; exact (hp_notSeq m hproj_eq.symm).elim
      exact ⟨hrt_eq ▸ hr_reach t, hne_all t ht⟩
    · exact Or.inr (Or.inl (mem_starTailGrow_iff.mpr ⟨r t, ⟨hr_U₀ t, hgt⟩, hr_reach t⟩))
  have hdisj : Disjoint (γ ⁻¹' O_L) (γ ⁻¹' (O_R ∪ O_C)) := by
    rw [Set.disjoint_left]
    intro t htL htRC
    obtain ⟨b₁, hb₁, hr₁⟩ := mem_starTailGrow_iff.mp htL
    rcases htRC with htR | htC
    · obtain ⟨b₂, hb₂, hr₂⟩ := mem_starTailGrow_iff.mp htR
      have heq := eq_of_mem_starTailGrow_singleton hr₁ hr₂
      subst heq
      linarith [hb₁.2, hb₂.2]
    · have heq := eq_of_mem_starTailGrow_singleton hr₁ htC.1
      subst heq
      have : (proj (pt p_s) : ℂ).im = s := hp_im
      linarith [hb₁.2]
  have ha_in : a ∈ Icc a b := left_mem_Icc.mpr hab
  have hb_in : b ∈ Icc a b := right_mem_Icc.mpr hab
  have hne1 : (Icc a b ∩ γ ⁻¹' O_L).Nonempty := by
    rcases hcross with ⟨hga, _⟩ | ⟨_, hgb⟩
    · exact ⟨a, ha_in, mem_starTailGrow_iff.mpr ⟨r a, ⟨hr_U₀ a, hga⟩, hr_reach a⟩⟩
    · exact ⟨b, hb_in, mem_starTailGrow_iff.mpr ⟨r b, ⟨hr_U₀ b, hgb⟩, hr_reach b⟩⟩
  have hne2 : (Icc a b ∩ γ ⁻¹' (O_R ∪ O_C)).Nonempty := by
    rcases hcross with ⟨_, hgb⟩ | ⟨hga, _⟩
    · exact ⟨b, hb_in, Or.inl (mem_starTailGrow_iff.mpr ⟨r b, ⟨hr_U₀ b, hgb⟩, hr_reach b⟩)⟩
    · exact ⟨a, ha_in, Or.inl (mem_starTailGrow_iff.mpr ⟨r a, ⟨hr_U₀ a, hga⟩, hr_reach a⟩)⟩
  obtain ⟨t, -, ht1, ht2⟩ := isPreconnected_Icc (a := a) (b := b)
    (γ ⁻¹' O_L) (γ ⁻¹' (O_R ∪ O_C))
    (hOL_open.preimage hγ_cont) ((hOR_open.union hOC_open).preimage hγ_cont)
    (fun t ht ↦ hpart t ht) hne1 hne2
  exact hdisj.le_bot ⟨ht1, ht2⟩

private theorem exists_real_btwn_not_seqIm {u v : ℝ} (huv : u < v) :
    ∃ s ∈ Ioo u v, ∀ n : ℕ, s ≠ (seqPt n : ℂ).im := by
  have hunc : ¬(Ioo u v).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    push Not
    rw [Cardinal.mk_Ioo_real huv]
    exact Cardinal.aleph0_lt_continuum
  have hcnt : (range fun n : ℕ ↦ (seqPt n : ℂ).im).Countable := countable_range _
  have hne : (Ioo u v \ range fun n : ℕ ↦ (seqPt n : ℂ).im).Nonempty := by
    by_contra hempty
    have hsub : Ioo u v ⊆ range fun n : ℕ ↦ (seqPt n : ℂ).im := by
      intro s hs
      by_contra hsnot
      exact hempty ⟨s, hs, hsnot⟩
    exact hunc (hcnt.mono hsub)
  obtain ⟨s, hsI, hsNot⟩ := hne
  exact ⟨s, hsI, fun n hEq ↦ hsNot ⟨n, hEq.symm⟩⟩

/-- `HewittStarDoubledCircle` is not locally arc connected at `base (pt 1)`. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    HewittStarDoubledCircle := by
  intro hLAC
  have h1U₀ : pt 1 ∈ rightSemi := by simp [rightSemi, proj]
  let W₀ : Set HewittStarDoubledCircle := starTailGrow rightSemi
  have hW₀_open : IsOpen W₀ := isOpen_starTailGrow isOpen_rightSemi
  have h1W₀ : base starAttach (pt 1) ∈ W₀ := Reached.baseSeed (pt 1) h1U₀
  obtain ⟨V, hV_open, h1V, hVW₀, hV_arc⟩ :=
    hLAC.exists_open (base starAttach (pt 1)) W₀ hW₀_open h1W₀
  have hbaseV_open : IsOpen (base starAttach ⁻¹' V) := hV_open.preimage continuous_base
  obtain ⟨ε, hε, hball⟩ := hbaseV_open.1 1 h1V
  obtain ⟨N, hN⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp seqPt_tendsto_one ε hε)
  have hptN_V : base starAttach (pt (seqPt N)) ∈ V :=
    hball (pt (seqPt N)) (hN N le_rfl) fun m hm ↦ (seqPt_ne_one m hm.symm).elim
  have htwN_V : base starAttach (twin N) ∈ V :=
    hball (twin N) (hN N le_rfl) fun m hm ↦ (seqPt_ne_one m hm.symm).elim
  have hneN : (⟨base starAttach (pt (seqPt N)), hptN_V⟩ : V) ≠
      ⟨base starAttach (twin N), htwN_V⟩ := fun hEq ↦ by
    have := base_injective (congrArg Subtype.val hEq)
    cases this
  obtain ⟨γV, hγV_inj⟩ := hV_arc.exists_injective_path _ _ hneN
  let γ : unitInterval → HewittStarDoubledCircle := fun t ↦ (γV t).val
  have hγ_cont : Continuous γ := continuous_subtypeVal.comp γV.continuous
  have hγ_inj : Function.Injective γ := fun s t h ↦ hγV_inj (Subtype.ext h)
  have hγ_W₀ : ∀ t : unitInterval, γ t ∈ W₀ := fun t ↦ hVW₀ (γV t).property
  have hγ0 : γ 0 = base starAttach (pt (seqPt N)) := congrArg Subtype.val γV.source
  have hγ1 : γ 1 = base starAttach (twin N) := congrArg Subtype.val γV.target
  let r : unitInterval → CircleDoubledSequence :=
    fun t ↦ (mem_starTailGrow_iff.mp (hγ_W₀ t)).choose
  have hr_U₀ : ∀ t, r t ∈ rightSemi := fun t ↦ (mem_starTailGrow_iff.mp (hγ_W₀ t)).choose_spec.1
  have hr_reach : ∀ t, γ t ∈ starTailGrow {r t} :=
    fun t ↦ (mem_starTailGrow_iff.mp (hγ_W₀ t)).choose_spec.2
  have hr_eq : ∀ t b, γ t ∈ starTailGrow {b} → r t = b :=
    fun t b hb ↦ eq_of_mem_starTailGrow_singleton (hr_reach t) hb
  have hr0 : r 0 = pt (seqPt N) := hr_eq 0 _ (hγ0 ▸ Reached.baseSeed _ rfl)
  have hr1 : r 1 = twin N := hr_eq 1 _ (hγ1 ▸ Reached.baseSeed _ rfl)
  let g : unitInterval → ℝ := fun t ↦ (proj (r t) : ℂ).im
  have hg0 : g 0 = (seqPt N : ℂ).im := by simp [g, hr0, proj]
  have hg1 : g 1 = (seqPt N : ℂ).im := by simp [g, hr1, proj]
  have hr_preimage_open : ∀ {S : Set CircleDoubledSequence}, IsOpen S → IsOpen (r ⁻¹' S) := by
    intro S hS
    have hEq : r ⁻¹' S = γ ⁻¹' starTailGrow S := by
      ext t
      constructor
      · intro ht
        exact mem_starTailGrow_iff.mpr ⟨r t, ht, hr_reach t⟩
      · intro ht
        obtain ⟨b, hb, hrb⟩ := mem_starTailGrow_iff.mp ht
        have : r t = b := hr_eq t b hrb
        change r t ∈ S
        rw [this]
        exact hb
    rw [hEq]
    exact (isOpen_starTailGrow hS).preimage hγ_cont
  have hnot_const : ∃ tstar : unitInterval, g tstar ≠ (seqPt N : ℂ).im := by
    by_contra hall
    push Not at hall
    have hr_pair : ∀ t : unitInterval, r t = pt (seqPt N) ∨ r t = twin N := by
      intro t
      have hproj_eq : proj (r t) = seqPt N :=
        eq_of_re_pos_of_im_eq (hr_U₀ t) (seqPt_re_pos N) (hall t)
      cases hr : r t with
      | pt z => rw [hr] at hproj_eq; exact Or.inl (congrArg pt hproj_eq)
      | twin m => rw [hr] at hproj_eq; exact Or.inr (congrArg twin (seqPt_injective hproj_eq))
    let A : Set unitInterval := r ⁻¹' ({twin N}ᶜ)
    let B : Set unitInterval := r ⁻¹' ({pt (seqPt N)}ᶜ)
    have hcov : (univ : Set unitInterval) ⊆ A ∪ B := by
      intro t _
      rcases hr_pair t with h | h
      · exact Or.inl (by simp [A, h])
      · exact Or.inr (by simp [B, h])
    obtain ⟨t, -, htA, htB⟩ := isPreconnected_univ A B
      (hr_preimage_open isOpen_compl_singleton) (hr_preimage_open isOpen_compl_singleton) hcov
      ⟨0, mem_univ _, by simp [A, hr0]⟩ ⟨1, mem_univ _, by simp [B, hr1]⟩
    rcases hr_pair t with h | h
    · exact htB h
    · exact htA h
  obtain ⟨tstar, htstar⟩ := hnot_const
  have hg_bounds : ∀ t, -1 < g t ∧ g t < 1 := by
    intro t
    have hre : 0 < (proj (r t) : ℂ).re := hr_U₀ t
    have hsq : (proj (r t) : ℂ).re ^ 2 + (proj (r t) : ℂ).im ^ 2 = 1 := by
      have h := Complex.normSq_eq_norm_sq (proj (r t) : ℂ)
      rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
      nlinarith
    exact ⟨by nlinarith, by nlinarith⟩
  rcases lt_or_gt_of_ne htstar with hlt | hgt
  · obtain ⟨s, ⟨hs1, hs2⟩, hs_not⟩ := exists_real_btwn_not_seqIm hlt
    have hs_lo : -1 < s := (hg_bounds tstar).1.trans hs1
    have hs_hi : s < 1 := hs2.trans (hg0 ▸ (hg_bounds 0).2)
    obtain ⟨t₁, ht₁, hγ₁⟩ := exists_cut_point_of_cross hγ_cont hγ_W₀ hr_U₀ hr_reach hr_eq
      hs_lo hs_hi hs_not tstar.property.1 (Or.inr ⟨hg0 ▸ hs2, hs1⟩)
    obtain ⟨t₂, ht₂, hγ₂⟩ := exists_cut_point_of_cross hγ_cont hγ_W₀ hr_U₀ hr_reach hr_eq
      hs_lo hs_hi hs_not tstar.property.2 (Or.inl ⟨hs1, hg1 ▸ hs2⟩)
    exact (ht₁.2.trans ht₂.1).ne (hγ_inj (hγ₁.trans hγ₂.symm))
  · obtain ⟨s, ⟨hs1, hs2⟩, hs_not⟩ := exists_real_btwn_not_seqIm hgt
    have hs_lo : -1 < s := (hg0 ▸ (hg_bounds 0).1).trans hs1
    have hs_hi : s < 1 := hs2.trans (hg_bounds tstar).2
    obtain ⟨t₁, ht₁, hγ₁⟩ := exists_cut_point_of_cross hγ_cont hγ_W₀ hr_U₀ hr_reach hr_eq
      hs_lo hs_hi hs_not tstar.property.1 (Or.inl ⟨hg0 ▸ hs1, hs2⟩)
    obtain ⟨t₂, ht₂, hγ₂⟩ := exists_cut_point_of_cross hγ_cont hγ_W₀ hr_U₀ hr_reach hr_eq
      hs_lo hs_hi hs_not tstar.property.2 (Or.inr ⟨hs2, hg1 ▸ hs1⟩)
    exact (ht₁.2.trans ht₂.1).ne (hγ_inj (hγ₁.trans hγ₂.symm))

end HewittStarDoubledCircle

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.HewittStarIndiscreteLoop
section _Consolidated_007

/-!
# Hewitt star indiscrete loop

We first construct a regular, Hausdorff, strongly connected, arc-connected, locally path connected,
countably metacompact space `TopologyByExample.HewittStarIndiscreteLoop.BaseSpace`: the Hewitt
star condensation over `Circle` anchored at `base (-1)` in which every raw point outside
`{base 1, base (-1)}` is connected to `base (-1)` by three distinct copies of
`TopologyByExample.BernsteinNiemytzkiCorkscrew.Space` (no corkscrew end is attached to `base 1`).

We then form `TopologyByExample.HewittStarIndiscreteLoop` by blowing up the single point `base 1`
into an indiscrete pair `{of (base 1), twin}` via the induced topology along
`proj : HewittStarIndiscreteLoop → BaseSpace` (`of x ↦ x`, `twin ↦ base 1`).

* `of (base 1)` and `twin` are distinct inseparable points, so the space is not T₀.
* Pulling back the topology of the regular, countably metacompact space `BaseSpace` along the
  surjection `proj` preserves regularity, strong connectedness, local path connectedness, and
  countable metacompactness.
* The space is not completely regular, as it is strongly connected yet separates `of (base 1)` from
  the closed set `{of (base (-1))}` topologically.
* The blown-up pair `{of (base 1), twin}` is joined by an injective loop going once around `Circle`,
  and all other distinct pairs lift injective paths in `BaseSpace`, making the space arc connected.
* Because no corkscrew end is attached to `base 1`, inside `proj ⁻¹' W₀` (grown from the open right
  semicircle `Re(z) > 0`), any injective path from `of (base 1)` to `twin` must leave `base 1` and
  therefore cross some horizontal cut-point `base p_s` (`s ≠ 0`, unique preimage under `proj`)
  twice, so the space is not locally arc connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample

namespace HewittStarIndiscreteLoop

open HewittBaseCondensation DoubleJones

/-! ### The regular star-condensed circle base -/

/-- Raw points of the condensation over `Circle` outside `{base 1, base (-1)}`. -/
abbrev Attachable :=
  {x : RawPoint Circle // x ≠ .base (1 : Circle) ∧ x ≠ .base (-1 : Circle)}

/-- The attachable raw points have the same cardinality as `Circle ⊕ ℝ`. -/
theorem cardinal_attachable : #Attachable = #(Circle ⊕ ℝ) := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans (cardinal_rawPoint Circle).le
  · exact Cardinal.mk_le_of_injective
      (f := fun i : Circle ⊕ ℝ ↦
        (⟨.cork i 0 (Niemytzki.axisPt 0),
          ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩⟩ : Attachable))
      fun _ _ h ↦ by
        have := congrArg Subtype.val h
        cases this
        rfl

/-- A fixed bijection attaching three distinct Bernstein–Niemytzki corkscrew copies to every
attachable raw point. -/
def starEnum : (Circle ⊕ ℝ) ≃ Fin 3 × Attachable :=
  Classical.choice (Cardinal.eq.mp (by
    have hc : 𝔠 ≤ #(Circle ⊕ ℝ) :=
      Cardinal.mk_real.symm.le.trans (Cardinal.mk_le_of_injective Sum.inr_injective)
    have hinf : ℵ₀ ≤ #(Circle ⊕ ℝ) :=
      Cardinal.aleph0_le_continuum.trans hc
    rw [Cardinal.mk_prod, cardinal_attachable]
    simp only [Cardinal.lift_uzero]
    have h3le : #(Fin 3) ≤ #(Circle ⊕ ℝ) := Cardinal.mk_le_aleph0.trans hinf
    exact (Cardinal.mul_eq_right hinf h3le (Cardinal.mk_ne_zero (Fin 3))).symm))

/-- The star attachment map: every corkscrew copy `i` joins `(starEnum i).2.val` at `.pos` to
`.base (-1)` at `.neg`, never touching `base 1`. -/
def starAttach (i : Circle ⊕ ℝ) : RawPoint Circle × RawPoint Circle :=
  ((starEnum i).2.val, .base (-1 : Circle))

/-- The underlying regular star-condensed circle before blowing up `base 1`. -/
abbrev BaseSpace : Type :=
  HewittBaseCondensation.Condensed Circle starAttach

/-- The anchor point `base starAttach (-1)` in `BaseSpace`. -/
def anchorPt : BaseSpace :=
  base starAttach (-1 : Circle)

/-- The unattached point `base starAttach 1` in `BaseSpace` that will be blown up. -/
def blownPt : BaseSpace :=
  base starAttach (1 : Circle)

private theorem blownPt_ne_anchorPt : blownPt ≠ anchorPt := fun h ↦
  TopologyByExample.Circle.one_ne_neg_one (base_injective h)

private theorem locallyPathConnectedSpace_base : LocallyPathConnectedSpace BaseSpace := by
  let _ : LocallyPathConnectedSpace Circle := TopologyByExample.Circle.locallyPathConnectedSpace
  infer_instance

private theorem countablyMetacompactSpace_base : CountablyMetacompactSpace BaseSpace :=
  countablyMetacompactSpace_condensed

private theorem stronglyConnectedSpace_base : StronglyConnectedSpace BaseSpace := by
  refine ⟨fun f x y ↦ ?_⟩
  have hnon1 (z : BaseSpace) (hz1 : z ≠ blownPt) : f z = f anchorPt := by
    by_cases hza : z = anchorPt
    · exact congrArg f hza
    · have hne1 : z.toRaw ≠ .base (1 : Circle) := fun h ↦ hz1 (Condensed.ext h)
      have hne2 : z.toRaw ≠ .base (-1 : Circle) := fun h ↦ hza (Condensed.ext h)
      let i := starEnum.symm (0, ⟨z.toRaw, hne1, hne2⟩)
      have h := BernsteinNiemytzkiCorkscrew.ideal_values_eq
        (f.comp ⟨copy starAttach i, continuous_copy i⟩)
      change f (copy starAttach i .neg) = f (copy starAttach i .pos) at h
      have hpos : copy starAttach i .pos = z := Condensed.ext (by
        change (starEnum i).2.val = z.toRaw
        simp [i])
      rw [hpos] at h
      exact h.symm
  have hblown : f blownPt = f anchorPt := by
    let a : ℕ → Circle := fun n ↦ Circle.exp (1 / ((n : ℝ) + 4))
    have ha_tend : Tendsto a atTop (𝓝 (1 : Circle)) := by
      have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 4) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      have hinv : Tendsto (fun n : ℕ ↦ ((n : ℝ) + 4)⁻¹) atTop (𝓝 0) :=
        tendsto_inv_atTop_zero.comp h1
      have hdiv : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 4)) atTop (𝓝 0) :=
        hinv.congr fun n ↦ (one_div _).symm
      have h0 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp
      rw [← h0]
      exact (Circle.exp.continuous.tendsto 0).comp hdiv
    have hfa : ∀ n : ℕ, f (base starAttach (a n)) = f anchorPt := by
      intro n
      apply hnon1
      intro hEq
      have ha1 : a n = 1 := base_injective hEq
      have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
      have hmem : 1 / ((n : ℝ) + 4) ∈ Icc (0 : ℝ) 1 :=
        ⟨by positivity, div_le_one_of_le₀ (by linarith) (by positivity)⟩
      have h0 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp
      have heq := Circle.exp_injOn_Icc hlt hmem ⟨le_rfl, zero_le_one⟩ (ha1.trans h0.symm)
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
      linarith
    have ht1 : Tendsto (fun n ↦ f (base starAttach (a n))) atTop (𝓝 (f blownPt)) :=
      ((f.continuous.comp continuous_base).tendsto 1).comp ha_tend
    have ht2 : Tendsto (fun n ↦ f (base starAttach (a n))) atTop (𝓝 (f anchorPt)) := by
      simp [hfa]
    exact tendsto_nhds_unique ht1 ht2
  have hconst (z : BaseSpace) : f z = f anchorPt := by
    by_cases hz : z = blownPt
    · exact hz ▸ hblown
    · exact hnon1 z hz
  exact (hconst x).trans (hconst y).symm

private def CleanFor (i : Circle ⊕ ℝ) (z : BaseSpace) : Prop :=
  ∀ (k : ℤ) (w : Niemytzki), z.toRaw ≠ .cork i k w

private theorem exists_clean_copy (z : Attachable) (a b : BaseSpace) :
    ∃ i : Circle ⊕ ℝ, (starEnum i).2 = z ∧ CleanFor i a ∧ CleanFor i b := by
  classical
  let idxOf (x : BaseSpace) : Option (Circle ⊕ ℝ) :=
    match x.toRaw with
    | .base _ => none
    | .cork j _ _ => some j
  let f : Fin 3 → Circle ⊕ ℝ := fun c ↦ starEnum.symm (c, z)
  have hf_inj : Function.Injective f := fun c₁ c₂ h ↦
    congrArg Prod.fst (starEnum.symm.injective h)
  have hbad : ∃ c : Fin 3, some (f c) ≠ idxOf a ∧ some (f c) ≠ idxOf b := by
    by_contra hall
    push Not at hall
    let g : Fin 3 → Option (Circle ⊕ ℝ) := fun c ↦ some (f c)
    have hg_inj : Function.Injective g := fun c₁ c₂ h ↦ hf_inj (Option.some.inj h)
    have hsub : ∀ c : Fin 3, g c ∈ ({idxOf a, idxOf b} : Finset (Option (Circle ⊕ ℝ))) := by
      intro c
      by_cases h1 : g c = idxOf a
      · exact Finset.mem_insert.mpr (Or.inl h1)
      · exact Finset.mem_insert.mpr (Or.inr (Finset.mem_singleton.mpr (hall c h1)))
    have hcard : Fintype.card (Fin 3) ≤
        ({idxOf a, idxOf b} : Finset (Option (Circle ⊕ ℝ))).card := by
      calc Fintype.card (Fin 3) = (Finset.univ.image g).card :=
            (Finset.card_image_of_injective _ hg_inj).symm
        _ ≤ ({idxOf a, idxOf b} : Finset (Option (Circle ⊕ ℝ))).card :=
            Finset.card_le_card (Finset.image_subset_iff.mpr fun c _ ↦ hsub c)
    have hle2 : ({idxOf a, idxOf b} : Finset (Option (Circle ⊕ ℝ))).card ≤ 2 :=
      Finset.card_le_two
    simp at hcard
    omega
  obtain ⟨c, hca, hcb⟩ := hbad
  refine ⟨f c, by simp [f], ?_, ?_⟩
  · intro k w hEq; exact hca (by simp [idxOf, hEq])
  · intro k w hEq; exact hcb (by simp [idxOf, hEq])

private theorem copy_injective_of_clean {i : Circle ⊕ ℝ}
    (hclean : CleanFor i ⟨(starAttach i).1⟩) :
    Function.Injective (copy starAttach i) := by
  intro t₁ t₂ hEq
  cases t₁ with
  | neg =>
    cases t₂ with
    | neg => rfl
    | pos => exact ((starEnum i).2.property.2 (congrArg Condensed.toRaw hEq).symm).elim
    | point k w => have := congrArg Condensed.toRaw hEq; cases this
  | pos =>
    cases t₂ with
    | neg => exact ((starEnum i).2.property.2 (congrArg Condensed.toRaw hEq)).elim
    | pos => rfl
    | point k w => exact (hclean k w (congrArg Condensed.toRaw hEq)).elim
  | point k₁ w₁ =>
    cases t₂ with
    | neg => have := congrArg Condensed.toRaw hEq; cases this
    | pos => exact (hclean k₁ w₁ (congrArg Condensed.toRaw hEq).symm).elim
    | point k₂ w₂ => have := congrArg Condensed.toRaw hEq; cases this; rfl

private theorem injectivelyPathConnectedSpace_base : InjectivelyPathConnectedSpace BaseSpace := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hneg_pos : (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos :=
    fun h ↦ by cases h
  obtain ⟨pUp, hpUp⟩ :=
    BernsteinNiemytzkiCorkscrew.injectivelyPathConnectedSpace.exists_injective_path .neg .pos
        hneg_pos
  obtain ⟨pDown, hpDown⟩ :=
    BernsteinNiemytzkiCorkscrew.injectivelyPathConnectedSpace.exists_injective_path .pos .neg
        hneg_pos.symm
  have hbase_to_cork (u : Circle) (j : Circle ⊕ ℝ) (k : ℤ) (w : Niemytzki) :
      ∃ p : Path (base starAttach u) ⟨.cork j k w⟩, Function.Injective p := by
    let z : BaseSpace := ⟨.cork j k w⟩
    have hz_att : z.toRaw ≠ .base 1 ∧ z.toRaw ≠ .base (-1) :=
      ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩
    obtain ⟨i, hi, hclean_z, _⟩ := exists_clean_copy ⟨z.toRaw, hz_att⟩ z z
    have hpos : copy starAttach i .pos = z :=
      Condensed.ext (show (starAttach i).1 = z.toRaw by rw [starAttach, hi])
    have hinj : Function.Injective (copy starAttach i) :=
      copy_injective_of_clean (by simpa [starAttach, hi] using hclean_z)
    let q₂ : Path anchorPt z := (pUp.map (continuous_copy i)).cast rfl hpos.symm
    have hq₂ : Function.Injective q₂ := hinj.comp hpUp
    by_cases hu : u = (-1 : Circle)
    · subst hu
      exact ⟨q₂, hq₂⟩
    · obtain ⟨c, hc⟩ := injectivelyPathConnectedSpace_circle.exists_injective_path u
        (-1 : Circle) hu
      let q₁ : Path (base starAttach u) anchorPt := c.map continuous_base
      have hq₁ : Function.Injective q₁ := base_injective.comp hc
      have hmeet : ∀ s t : unitInterval, q₁ s = q₂ t → s = 1 ∧ t = 0 := by
        intro s t hEq
        change base starAttach (c s) = copy starAttach i (pUp t) at hEq
        have ht0 : pUp t = .neg := by
          cases ht : pUp t with
          | neg => rfl
          | pos =>
            rw [ht, hpos] at hEq
            have := congrArg Condensed.toRaw hEq
            cases this
          | point k' w' =>
            rw [ht] at hEq
            have := congrArg Condensed.toRaw hEq
            cases this
        have ht_zero : t = 0 := hpUp (ht0.trans pUp.source.symm)
        have hs_one : s = 1 := by
          rw [ht0] at hEq
          have hcs : c s = (-1 : Circle) := base_injective hEq
          exact hc (hcs.trans c.target.symm)
        exact ⟨hs_one, ht_zero⟩
      exact ⟨q₁.trans q₂, injective_path_trans q₁ q₂ hq₁ hq₂ hmeet⟩
  rcases x with ⟨rx⟩
  rcases y with ⟨ry⟩
  cases rx with
  | base u =>
    cases ry with
    | base v =>
      have huv : u ≠ v := fun h ↦ hxy (congrArg (base starAttach) h)
      obtain ⟨c, hc⟩ := injectivelyPathConnectedSpace_circle.exists_injective_path u v huv
      exact ⟨c.map continuous_base, base_injective.comp hc⟩
    | cork j k w => exact hbase_to_cork u j k w
  | cork j₁ k₁ w₁ =>
    cases ry with
    | base v =>
      obtain ⟨p, hp⟩ := hbase_to_cork v j₁ k₁ w₁
      exact ⟨p.symm, fun s t h ↦ by simpa using congrArg unitInterval.symm (hp h)⟩
    | cork j₂ k₂ w₂ =>
      let x₀ : BaseSpace := ⟨.cork j₁ k₁ w₁⟩
      let y₀ : BaseSpace := ⟨.cork j₂ k₂ w₂⟩
      have hx_att : x₀.toRaw ≠ .base 1 ∧ x₀.toRaw ≠ .base (-1) :=
        ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩
      have hy_att : y₀.toRaw ≠ .base 1 ∧ y₀.toRaw ≠ .base (-1) :=
        ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩
      obtain ⟨i₁, hi₁, hclean₁x, hclean₁y⟩ := exists_clean_copy ⟨x₀.toRaw, hx_att⟩ x₀ y₀
      obtain ⟨i₂, hi₂, hclean₂x, hclean₂y⟩ := exists_clean_copy ⟨y₀.toRaw, hy_att⟩ x₀ y₀
      have hi_ne : i₁ ≠ i₂ := fun hEq ↦ hxy (by
        have h := congrArg (fun j ↦ (starEnum j).2.val) hEq
        rw [hi₁, hi₂] at h
        exact Condensed.ext h)
      have hpos₁ : copy starAttach i₁ .pos = x₀ :=
        Condensed.ext (show (starAttach i₁).1 = x₀.toRaw by rw [starAttach, hi₁])
      have hpos₂ : copy starAttach i₂ .pos = y₀ :=
        Condensed.ext (show (starAttach i₂).1 = y₀.toRaw by rw [starAttach, hi₂])
      have hinj₁ : Function.Injective (copy starAttach i₁) :=
        copy_injective_of_clean (by simpa [starAttach, hi₁] using hclean₁x)
      have hinj₂ : Function.Injective (copy starAttach i₂) :=
        copy_injective_of_clean (by simpa [starAttach, hi₂] using hclean₂y)
      let q₁ : Path x₀ anchorPt := (pDown.map (continuous_copy i₁)).cast hpos₁.symm rfl
      let q₂ : Path anchorPt y₀ := (pUp.map (continuous_copy i₂)).cast rfl hpos₂.symm
      have hmeet : ∀ s t : unitInterval, q₁ s = q₂ t → s = 1 ∧ t = 0 := by
        intro s t hEq
        change copy starAttach i₁ (pDown s) = copy starAttach i₂ (pUp t) at hEq
        have hboth_neg : pDown s = .neg ∧ pUp t = .neg := by
          cases h1 : pDown s with
          | neg =>
            cases h2 : pUp t with
            | neg => exact ⟨rfl, rfl⟩
            | pos =>
              rw [h1, h2, hpos₂] at hEq
              have := congrArg Condensed.toRaw hEq
              cases this
            | point k w =>
              rw [h1, h2] at hEq
              have := congrArg Condensed.toRaw hEq
              cases this
          | pos =>
            cases h2 : pUp t with
            | neg =>
              rw [h1, h2, hpos₁] at hEq
              have := congrArg Condensed.toRaw hEq
              cases this
            | pos =>
              rw [h1, h2, hpos₁, hpos₂] at hEq
              exact (hxy hEq).elim
            | point k w =>
              rw [h1, h2, hpos₁] at hEq
              exact (hclean₂x k w (congrArg Condensed.toRaw hEq)).elim
          | point k₁' w₁' =>
            cases h2 : pUp t with
            | neg =>
              rw [h1, h2] at hEq
              have := congrArg Condensed.toRaw hEq
              cases this
            | pos =>
              rw [h1, h2, hpos₂] at hEq
              exact (hclean₁y k₁' w₁' (congrArg Condensed.toRaw hEq).symm).elim
            | point k₂' w₂' =>
              rw [h1, h2] at hEq
              have := congrArg Condensed.toRaw hEq
              cases this
              exact (hi_ne rfl).elim
        exact ⟨hpDown (hboth_neg.1.trans pDown.target.symm),
          hpUp (hboth_neg.2.trans pUp.source.symm)⟩
      exact ⟨q₁.trans q₂, injective_path_trans q₁ q₂ (hinj₁.comp hpDown) (hinj₂.comp hpUp) hmeet⟩

end HewittStarIndiscreteLoop

/-! ### Blowing up `base 1` into an indiscrete pair -/

/-- The Hewitt star indiscrete loop: `HewittStarIndiscreteLoop.BaseSpace` with the unattached
point `base 1` blown up into an indiscrete pair `{of (base 1), twin}`. -/
inductive HewittStarIndiscreteLoop : Type where
  /-- A point of `BaseSpace`. -/
  | of (x : HewittStarIndiscreteLoop.BaseSpace)
  /-- The inseparable twin of `of (base 1)`. -/
  | twin

namespace HewittStarIndiscreteLoop

open HewittBaseCondensation DoubleJones

/-- Projection collapsing the indiscrete pair `{of blownPt, twin}` to `blownPt`. -/
def proj : HewittStarIndiscreteLoop → BaseSpace
  | .of x => x
  | .twin => blownPt

instance instTopologicalSpace : TopologicalSpace HewittStarIndiscreteLoop :=
  TopologicalSpace.induced proj inferInstance

instance : Nonempty HewittStarIndiscreteLoop := ⟨twin⟩

instance : Nontrivial HewittStarIndiscreteLoop := ⟨⟨of blownPt, twin, fun h ↦ by cases h⟩⟩

/-- `HewittStarIndiscreteLoop` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton HewittStarIndiscreteLoop :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

theorem continuous_proj : Continuous proj := continuous_induced_dom

theorem continuous_of : Continuous of :=
  continuous_induced_rng.mpr continuous_id

theorem of_injective : Function.Injective of := fun _ _ h ↦ by cases h; rfl

theorem proj_surjective : Function.Surjective proj := fun x ↦ ⟨of x, rfl⟩

/-- `of blownPt` and `twin` are inseparable, so `HewittStarIndiscreteLoop` is not T₀. -/
theorem not_t0Space : ¬T0Space HewittStarIndiscreteLoop := by
  intro h
  have hinsep : Inseparable (of blownPt) twin := by
    rw [inseparable_iff_forall_isOpen]
    intro U hU
    obtain ⟨V, _, rfl⟩ := isOpen_induced_iff.mp hU
    rfl
  exact (fun hEq : of blownPt = twin ↦ by cases hEq) hinsep.eq

/-- `HewittStarIndiscreteLoop` is regular, inheriting regularity from `BaseSpace` via the induced
topology. -/
theorem regularSpace : RegularSpace HewittStarIndiscreteLoop :=
  IsInducing.regularSpace ⟨rfl⟩

/-- `HewittStarIndiscreteLoop` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace HewittStarIndiscreteLoop := by
  refine ⟨fun f x y ↦ ?_⟩
  have hbase : ∀ u v : BaseSpace, f (of u) = f (of v) :=
    stronglyConnectedSpace_base.apply_eq_apply (f.comp ⟨of, continuous_of⟩)
  have htwin : f twin = f (of blownPt) := by
    have hinsep : Inseparable twin (of blownPt) := by
      rw [inseparable_iff_forall_isOpen]
      intro U hU
      obtain ⟨V, _, rfl⟩ := isOpen_induced_iff.mp hU
      rfl
    exact (hinsep.map f.continuous).eq
  cases x with
  | of u =>
    cases y with
    | of v => exact hbase u v
    | twin => exact (hbase u blownPt).trans htwin.symm
  | twin =>
    cases y with
    | of v => exact htwin.trans (hbase blownPt v)
    | twin => rfl

/-- `HewittStarIndiscreteLoop` is not completely regular: it is strongly connected, yet
`of blownPt` does not belong to the closed set `{of anchorPt}`. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace HewittStarIndiscreteLoop := by
  intro hCR
  have hcl : IsClosed ({of anchorPt} : Set HewittStarIndiscreteLoop) := by
    have hEq : ({of anchorPt} : Set HewittStarIndiscreteLoop) = proj ⁻¹' {anchorPt} := by
      ext z
      cases z with
      | of x => simp [proj, of_injective.eq_iff]
      | twin => simp [proj, blownPt_ne_anchorPt]
    rw [hEq]
    exact isClosed_singleton.preimage continuous_proj
  have hnot : of blownPt ∉ ({of anchorPt} : Set HewittStarIndiscreteLoop) := fun h ↦
    blownPt_ne_anchorPt (of_injective h)
  obtain ⟨f, hf_cont, hf0, hf1⟩ := hCR.completely_regular (of blownPt) {of anchorPt} hcl hnot
  let g : C(HewittStarIndiscreteLoop, ℝ) := ⟨fun z ↦ (f z : ℝ), continuous_subtypeVal.comp hf_cont⟩
  have heq := stronglyConnectedSpace.apply_eq_apply g (of blownPt) (of anchorPt)
  change (f (of blownPt) : ℝ) = (f (of anchorPt) : ℝ) at heq
  rw [hf0, hf1 rfl] at heq
  norm_num at heq

/-- `HewittStarIndiscreteLoop` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace HewittStarIndiscreteLoop := by
  let _ := locallyPathConnectedSpace_base
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hW_open, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨V, ⟨hV_nhds, hV_pc⟩, hVW⟩ :=
    (LocallyPathConnectedSpace.path_connected_basis (proj x)).mem_iff.mp (hW_open.mem_nhds hxO)
  refine ⟨proj ⁻¹' V, continuous_proj.continuousAt.preimage_mem_nhds hV_nhds, ?_,
    (preimage_mono hVW).trans hOU⟩
  refine ⟨x, show proj x ∈ V from mem_of_mem_nhds hV_nhds, fun y hy ↦ ?_⟩
  obtain ⟨p, hp⟩ := hV_pc.joinedIn (proj x) (mem_of_mem_nhds hV_nhds) (proj y) hy
  let qFun : unitInterval → HewittStarIndiscreteLoop :=
    fun t ↦ if t = 0 then x else if t = 1 then y else of (p t)
  have hproj_q : proj ∘ qFun = p := by
    ext t
    dsimp only [Function.comp_def, qFun]
    by_cases h0 : t = 0
    · simp [h0]
    · by_cases h1 : t = 1
      · simp [h1]
      · simp [h0, h1, proj]
  have hq_cont : Continuous qFun := by
    rw [continuous_induced_rng]
    simpa only [hproj_q] using p.continuous
  let q : Path x y :=
    { toFun := qFun
      continuous_toFun := hq_cont
      source' := by simp [qFun]
      target' := by
        have h10 : (1 : unitInterval) ≠ 0 := one_ne_zero
        simp [qFun, h10] }
  refine ⟨q, fun t ↦ ?_⟩
  change proj (qFun t) ∈ V
  have : proj (qFun t) = p t := congrFun hproj_q t
  rw [this]
  exact hp t

/-- `HewittStarIndiscreteLoop` is arc connected: `of blownPt` and `twin` are joined by an injective
loop around `Circle`, and all other pairs lift injective paths in `BaseSpace`. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace HewittStarIndiscreteLoop := by
  have hloop : ∃ p : Path (of blownPt) twin, Function.Injective p := by
    let loopFun : unitInterval → HewittStarIndiscreteLoop :=
      fun t ↦ if t = 1 then twin else of (base starAttach (Circle.exp (2 * Real.pi * (t : ℝ))))
    have hproj_loop : proj ∘ loopFun =
        fun t : unitInterval ↦ base starAttach (Circle.exp (2 * Real.pi * (t : ℝ))) := by
      ext t
      dsimp only [Function.comp_def, loopFun]
      by_cases h1 : t = 1
      · subst h1
        have hcoe1 : ((1 : unitInterval) : ℝ) = 1 := rfl
        simp only [↓reduceIte]
        rw [hcoe1, mul_one, Circle.exp_two_pi]
        rfl
      · simp [h1, proj]
    have hcont : Continuous loopFun := by
      rw [continuous_induced_rng, hproj_loop]
      exact continuous_base.comp (Circle.exp.continuous.comp
        (continuous_const.mul continuous_subtypeVal))
    let p : Path (of blownPt) twin :=
      { toFun := loopFun
        continuous_toFun := hcont
        source' := by
          have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one
          simp [loopFun, h01, blownPt]
        target' := by simp [loopFun] }
    refine ⟨p, fun s t hEq ↦ ?_⟩
    by_cases hs : s = 1
    · by_cases ht : t = 1
      · exact hs.trans ht.symm
      · exfalso
        change loopFun s = loopFun t at hEq
        simp [loopFun, hs, ht] at hEq
    · by_cases ht : t = 1
      · exfalso
        change loopFun s = loopFun t at hEq
        simp [loopFun, hs, ht] at hEq
      · have h' : Circle.exp (2 * Real.pi * (s : ℝ)) = Circle.exp (2 * Real.pi * (t : ℝ)) := by
          change loopFun s = loopFun t at hEq
          simp only [loopFun, hs, ht, ↓reduceIte] at hEq
          exact base_injective (of_injective hEq)
        have hcexp : Complex.exp ((2 * Real.pi * (s : ℝ) : ℝ) * Complex.I) =
            Complex.exp ((2 * Real.pi * (t : ℝ) : ℝ) * Complex.I) := by
          simpa only [Circle.coe_exp] using congrArg Subtype.val h'
        obtain ⟨k, hk⟩ := Complex.exp_eq_exp_iff_exists_int.mp hcexp
        have him := congrArg Complex.im hk
        simp only [Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.I_im, mul_one,
          Complex.ofReal_im, Complex.I_re, mul_zero, add_zero, Complex.add_im,
          Complex.intCast_re, Complex.intCast_im, zero_mul, Complex.re_ofNat,
          Complex.im_ofNat, sub_zero] at him
        have hpi : 2 * Real.pi ≠ 0 := by positivity [Real.pi_pos]
        have hst : (s : ℝ) = (t : ℝ) + (k : ℝ) := by
          apply mul_left_cancel₀ hpi
          linarith
        have hs_lt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun h ↦ hs (Subtype.ext h))
        have ht_lt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun h ↦ ht (Subtype.ext h))
        have hk_gt : (-1 : ℝ) < (k : ℝ) := by linarith [s.property.1]
        have hk_lt : (k : ℝ) < 1 := by linarith [t.property.1]
        have hk0 : k = 0 := by
          have h1 : (-1 : ℤ) < k := by exact_mod_cast hk_gt
          have h2 : k < (1 : ℤ) := by exact_mod_cast hk_lt
          omega
        subst hk0
        exact Subtype.ext (by simpa using hst)
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | of u =>
    cases y with
    | of v =>
      have huv : u ≠ v := fun h ↦ hxy (congrArg of h)
      obtain ⟨p, hp⟩ := injectivelyPathConnectedSpace_base.exists_injective_path u v huv
      exact ⟨p.map continuous_of, of_injective.comp hp⟩
    | twin =>
      by_cases hu : u = blownPt
      · subst hu; exact hloop
      · obtain ⟨p, hp⟩ := injectivelyPathConnectedSpace_base.exists_injective_path u blownPt hu
        let qFun : unitInterval → HewittStarIndiscreteLoop :=
          fun t ↦ if t = 1 then twin else of (p t)
        have hproj_q : proj ∘ qFun = p := by
          ext t
          dsimp only [Function.comp_def, qFun]
          by_cases h1 : t = 1
          · simp [h1, proj]
          · simp [h1, proj]
        have hcont : Continuous qFun := by
          rw [continuous_induced_rng, hproj_q]; exact p.continuous
        let q : Path (of u) twin :=
          { toFun := qFun
            continuous_toFun := hcont
            source' := by have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one; simp [qFun, h01]
            target' := by simp [qFun] }
        refine ⟨q, fun s t hEq ↦ ?_⟩
        by_cases hs : s = 1
        · by_cases ht : t = 1
          · exact hs.trans ht.symm
          · exfalso; change qFun s = qFun t at hEq; simp [qFun, hs, ht] at hEq
        · by_cases ht : t = 1
          · exfalso; change qFun s = qFun t at hEq; simp [qFun, hs, ht] at hEq
          · change qFun s = qFun t at hEq
            simp only [qFun, hs, ht, ↓reduceIte] at hEq
            exact hp (of_injective hEq)
  | twin =>
    cases y with
    | twin => exact (hxy rfl).elim
    | of v =>
      by_cases hv : v = blownPt
      · subst hv
        obtain ⟨p, hp⟩ := hloop
        exact ⟨p.symm, fun s t h ↦ by simpa using congrArg unitInterval.symm (hp h)⟩
      · obtain ⟨p, hp⟩ := injectivelyPathConnectedSpace_base.exists_injective_path blownPt v
          (Ne.symm hv)
        let qFun : unitInterval → HewittStarIndiscreteLoop :=
          fun t ↦ if t = 0 then twin else of (p t)
        have hproj_q : proj ∘ qFun = p := by
          ext t
          dsimp only [Function.comp_def, qFun]
          by_cases h0 : t = 0
          · simp [h0, proj]
          · simp [h0, proj]
        have hcont : Continuous qFun := by
          rw [continuous_induced_rng, hproj_q]; exact p.continuous
        let q : Path twin (of v) :=
          { toFun := qFun
            continuous_toFun := hcont
            source' := by simp [qFun]
            target' := by have h10 : (1 : unitInterval) ≠ 0 := one_ne_zero; simp [qFun, h10] }
        refine ⟨q, fun s t hEq ↦ ?_⟩
        by_cases hs : s = 0
        · by_cases ht : t = 0
          · exact hs.trans ht.symm
          · exfalso; change qFun s = qFun t at hEq; simp [qFun, hs, ht] at hEq
        · by_cases ht : t = 0
          · exfalso; change qFun s = qFun t at hEq; simp [qFun, hs, ht] at hEq
          · change qFun s = qFun t at hEq
            simp only [qFun, hs, ht, ↓reduceIte] at hEq
            exact hp (of_injective hEq)

/-- `HewittStarIndiscreteLoop` is countably metacompact: any countable open cover is the preimage
of a countable open cover of `BaseSpace`, whose point-finite open refinement pulls back directly. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace HewittStarIndiscreteLoop := by
  let _ := countablyMetacompactSpace_base
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  have hpre_eq : ∀ u ∈ U, proj ⁻¹' (of ⁻¹' u) = u := by
    intro u hu
    obtain ⟨w, _, rfl⟩ := isOpen_induced_iff.mp (hUo u hu)
    rfl
  let U' : Set (Set BaseSpace) := (fun u ↦ of ⁻¹' u) '' U
  have hU'c : U'.Countable := hUc.image _
  have hU'o : ∀ u' ∈ U', IsOpen u' := by
    rintro _ ⟨u, hu, rfl⟩
    exact (hUo u hu).preimage continuous_of
  have hU'cov : ⋃₀ U' = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨u, hu, hyu⟩ := mem_sUnion.mp (hUcov ▸ mem_univ (of y))
    exact mem_sUnion.mpr ⟨of ⁻¹' u, ⟨u, hu, rfl⟩, hyu⟩
  obtain ⟨V', hV'o, hV'cov, hV'pf, hV'ref⟩ :=
    countablyMetacompactSpace_base.pointFinite_refinement U' hU'c hU'o hU'cov
  let V : Set (Set HewittStarIndiscreteLoop) := (fun w ↦ proj ⁻¹' w) '' V'
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨w, hw, rfl⟩
    exact (hV'o w hw).preimage continuous_proj
  · apply eq_univ_of_forall
    intro x
    obtain ⟨w, hw, hxw⟩ := mem_sUnion.mp (hV'cov ▸ mem_univ (proj x))
    exact mem_sUnion.mpr ⟨proj ⁻¹' w, ⟨w, hw, rfl⟩, hxw⟩
  · intro x
    have hfin : {w : V' | proj x ∈ w.val}.Finite := hV'pf (proj x)
    have : Finite {w : V' | proj x ∈ w.val} := hfin.to_subtype
    let f : {v : V | x ∈ v.val} → {w : V' | proj x ∈ w.val} := fun v ↦
      ⟨⟨v.val.property.choose, v.val.property.choose_spec.1⟩, by
        have hv : proj ⁻¹' v.val.property.choose = v.val.val := v.val.property.choose_spec.2
        have hx : x ∈ v.val.val := v.property
        rwa [← hv] at hx⟩
    have hf_inj : Function.Injective f := by
      intro v₁ v₂ hEq
      have hw : v₁.val.property.choose = v₂.val.property.choose :=
        congrArg (fun z : {w : V' | proj x ∈ w.val} ↦ z.val.val) hEq
      apply Subtype.ext
      apply Subtype.ext
      rw [← v₁.val.property.choose_spec.2, ← v₂.val.property.choose_spec.2, hw]
    have : Finite {v : V | x ∈ v.val} := Finite.of_injective f hf_inj
    exact Set.toFinite _
  · rintro _ ⟨w, hw, rfl⟩
    obtain ⟨u', ⟨u, hu, rfl⟩, hwu⟩ := hV'ref w hw
    exact ⟨u, hu, by rw [← hpre_eq u hu]; exact preimage_mono hwu⟩

/-! ### Failure of local arc connectedness at `of blownPt` -/

private def starEndTail (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space :=
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  if b then h.choose_spec.choose else h.choose

private theorem isOpen_starEndTail (b : Bool) : IsOpen (starEndTail b) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  cases b
  · exact h.choose_spec.choose_spec.1
  · exact h.choose_spec.choose_spec.2.1

private theorem disjoint_starEndTail : Disjoint (starEndTail false) (starEndTail true) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  exact h.choose_spec.choose_spec.2.2.2.2

private theorem tip_mem_starEndTail_iff (b c : Bool) : tip c ∈ starEndTail b ↔ c = b := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  have hneg : tip false ∈ starEndTail false := h.choose_spec.choose_spec.2.2.1
  have hpos : tip true ∈ starEndTail true := h.choose_spec.choose_spec.2.2.2.1
  have hdisj := disjoint_starEndTail
  cases b <;> cases c
  · simp [hneg]
  · simp [disjoint_right.mp hdisj hpos]
  · simp [disjoint_left.mp hdisj hneg]
  · simp [hpos]

private def starTailGrow (V : Set Circle) : Set BaseSpace :=
  grow starAttach V (fun _ ↦ ∅) (fun _ ↦ starEndTail)

private theorem isOpen_starTailGrow {V : Set Circle} (hV : IsOpen V) :
    IsOpen (starTailGrow V) :=
  isOpen_grow (fun _ _ h ↦ h) (fun _ b c ↦ tip_mem_starEndTail_iff b c) hV
    (fun _ ↦ isOpen_empty) (fun _ b ↦ isOpen_starEndTail b)

private theorem mem_starTailGrow_iff {V : Set Circle} {x : BaseSpace} :
    x ∈ starTailGrow V ↔ ∃ b ∈ V, x ∈ starTailGrow {b} := by
  constructor
  · intro hx
    change Reached starAttach V (fun _ ↦ ∅) (fun _ ↦ starEndTail) x at hx
    induction hx with
    | baseSeed b hb => exact ⟨b, hb, Reached.baseSeed b rfl⟩
    | corkSeed _ _ _ h => exact False.elim h
    | child i k y c _ ht ih =>
      obtain ⟨b, hb, hrb⟩ := ih
      exact ⟨b, hb, Reached.child i k y c hrb ht⟩
  · rintro ⟨b, hb, hrb⟩
    exact grow_mono (singleton_subset_iff.mpr hb) (fun _ ↦ Subset.rfl) (fun _ _ ↦ Subset.rfl) hrb

private theorem eq_of_mem_starTailGrow_singleton {b₁ b₂ : Circle} {x : BaseSpace}
    (h₁ : x ∈ starTailGrow {b₁}) (h₂ : x ∈ starTailGrow {b₂}) : b₁ = b₂ := by
  change Reached starAttach {b₁} (fun _ ↦ ∅) (fun _ ↦ starEndTail) x at h₁
  induction h₁ with
  | baseSeed b hb =>
    have hb₁ : b = b₁ := hb
    cases (show Reached starAttach {b₂} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        (base starAttach b) from h₂) with
    | baseSeed _ hb₂ => exact hb₁.symm.trans hb₂
  | corkSeed _ _ _ h => exact False.elim h
  | child i k y c₁ _ ht₁ ih =>
    cases (show Reached starAttach {b₂} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        ⟨.cork i k y⟩ from h₂) with
    | corkSeed _ _ _ h => exact False.elim h
    | child _ _ _ c₂ hp₂ ht₂ =>
      have hc : c₁ = c₂ := by
        cases c₁ <;> cases c₂
        · rfl
        · exact False.elim (disjoint_left.mp disjoint_starEndTail ht₁ ht₂)
        · exact False.elim (disjoint_left.mp disjoint_starEndTail ht₂ ht₁)
        · rfl
      subst hc
      exact ih hp₂

private theorem starTailGrow_one_eq_singleton : starTailGrow {(1 : Circle)} = {blownPt} := by
  ext x
  constructor
  · intro hx
    change Reached starAttach {(1 : Circle)} (fun _ ↦ ∅) (fun _ ↦ starEndTail) x at hx
    induction hx with
    | baseSeed b hb =>
      have : b = 1 := hb
      exact congrArg (base starAttach) this
    | corkSeed _ _ _ h => exact False.elim h
    | child i k y c _ _ ih =>
      exfalso
      cases c
      · exact blownPt_ne_anchorPt ih.symm
      · exact (starEnum i).2.property.1 (congrArg Condensed.toRaw ih)
  · rintro rfl
    exact Reached.baseSeed 1 rfl

private theorem isOpen_starTailGrow_singleton_sdiff {b₀ : Circle} (hb₀ : b₀ ≠ (-1 : Circle)) :
    IsOpen (starTailGrow {b₀} \ {base starAttach b₀}) := by
  classical
  let S : Set BaseSpace := starTailGrow {b₀} \ {base starAttach b₀}
  refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · have hpre : base starAttach ⁻¹' S = ∅ := by
      ext b
      simp only [S, preimage_sdiff, starTailGrow, preimage_base_grow, Set.mem_sdiff,
        mem_singleton_iff, mem_preimage, base_injective.eq_iff, and_not_self, mem_empty_iff_false]
    rw [hpre]
    exact isOpen_empty
  · have hanchor_not : anchor starAttach i false ∉ starTailGrow {b₀} := by
      intro hmem
      have : (-1 : Circle) ∈ base starAttach ⁻¹' starTailGrow {b₀} := hmem
      dsimp only [starTailGrow] at this
      rw [preimage_base_grow] at this
      exact hb₀ this.symm
    have hpre_grow : copy starAttach i ⁻¹' starTailGrow {b₀} =
        if anchor starAttach i true ∈ starTailGrow {b₀} then starEndTail true else ∅ := by
      dsimp only [starTailGrow]
      rw [preimage_copy_grow (S := fun _ ↦ ∅) (fun _ _ h ↦ h)
        (fun _ b c ↦ tip_mem_starEndTail_iff b c)]
      ext t
      simp only [empty_union, mem_iUnion]
      constructor
      · rintro ⟨b, hb, ht⟩
        cases b
        · exact (hanchor_not hb).elim
        · simpa [hb] using ht
      · intro ht
        by_cases hpos : anchor starAttach i true ∈
            grow starAttach {b₀} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        · simp only [hpos, ↓reduceIte] at ht
          exact ⟨true, hpos, ht⟩
        · simp only [hpos, ↓reduceIte] at ht
          exact ht.elim
    have hpre_pt : copy starAttach i ⁻¹' {base starAttach b₀} =
        if anchor starAttach i true = base starAttach b₀ then
          ({DoubleJones.Space.pos} : Set BernsteinNiemytzkiCorkscrew.Space)
        else ∅ := by
      ext t
      cases t with
      | neg =>
        simp only [mem_preimage, mem_singleton_iff]
        split_ifs
        · exact ⟨fun hEq ↦ (hb₀ (base_injective hEq).symm).elim, fun h ↦ by cases h⟩
        · exact ⟨fun hEq ↦ (hb₀ (base_injective hEq).symm).elim, False.elim⟩
      | pos =>
        change anchor starAttach i true = base starAttach b₀ ↔ _
        split_ifs with hEq <;> simp [hEq]
      | point k y =>
        simp only [mem_preimage, mem_singleton_iff]
        split_ifs
        · constructor
          · intro hEq; have := congrArg Condensed.toRaw hEq; cases this
          · intro h; cases h
        · constructor
          · intro hEq; have := congrArg Condensed.toRaw hEq; cases this
          · exact False.elim
    rw [preimage_sdiff, hpre_grow, hpre_pt]
    split_ifs
    · exact (isOpen_starEndTail true).sdiff isClosed_singleton
    · exact (isOpen_starEndTail true).sdiff isClosed_empty
    · exact isOpen_empty.sdiff isClosed_singleton
    · exact isOpen_empty.sdiff isClosed_empty

private def rightSemi : Set Circle :=
  {z | 0 < (z : ℂ).re}

private theorem isOpen_rightSemi : IsOpen rightSemi :=
  isOpen_lt continuous_const (Complex.continuous_re.comp continuous_subtypeVal)

private theorem eq_of_re_pos_of_im_eq {z w : Circle} (hz : 0 < (z : ℂ).re) (hw : 0 < (w : ℂ).re)
    (him : (z : ℂ).im = (w : ℂ).im) : z = w := by
  have hsq₁ : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (z : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have hsq₂ : (w : ℂ).re ^ 2 + (w : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (w : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have hfac : ((z : ℂ).re - (w : ℂ).re) * ((z : ℂ).re + (w : ℂ).re) = 0 := by
    rw [him] at hsq₁
    linarith
  have hre : (z : ℂ).re = (w : ℂ).re :=
    sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_right (by linarith))
  exact Subtype.ext (Complex.ext hre him)

private theorem exists_cut_point_of_cross {γH : unitInterval → BaseSpace}
    (hγH_cont : Continuous γH)
    {r : unitInterval → Circle}
    (hr_U₀ : ∀ t, r t ∈ rightSemi)
    (hr_reach : ∀ t, γH t ∈ starTailGrow {r t})
    (hr_eq : ∀ t b, γH t ∈ starTailGrow {b} → r t = b)
    {s : ℝ} (hs_lo : -1 < s) (hs_hi : s < 1)
    {a b : unitInterval} (hab : a ≤ b)
    (hcross : ((r a : ℂ).im < s ∧ s < (r b : ℂ).im) ∨ (s < (r a : ℂ).im ∧ (r b : ℂ).im < s)) :
    ∃ t ∈ Ioo a b, γH t = base starAttach (Circle.exp (Real.arcsin s)) := by
  let p_s : Circle := Circle.exp (Real.arcsin s)
  have hp_im : (p_s : ℂ).im = s := by
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im]
    exact Real.sin_arcsin hs_lo.le hs_hi.le
  have hp_re : 0 < (p_s : ℂ).re := by
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_arcsin]
    exact Real.sqrt_pos.mpr (by nlinarith)
  have hp_ne_neg : p_s ≠ (-1 : Circle) := fun hEq ↦ by
    have hre : (p_s : ℂ).re = (-1 : ℝ) := by
      have := congrArg (fun z : Circle ↦ (z : ℂ).re) hEq
      simpa using this
    linarith
  let L : Set Circle := {z ∈ rightSemi | (z : ℂ).im < s}
  let R : Set Circle := {z ∈ rightSemi | s < (z : ℂ).im}
  have hL_open : IsOpen L :=
    isOpen_rightSemi.inter (isOpen_lt (Complex.continuous_im.comp continuous_subtypeVal)
      continuous_const)
  have hR_open : IsOpen R :=
    isOpen_rightSemi.inter (isOpen_lt continuous_const
      (Complex.continuous_im.comp continuous_subtypeVal))
  let O_L : Set BaseSpace := starTailGrow L
  let O_R : Set BaseSpace := starTailGrow R
  let O_C : Set BaseSpace := starTailGrow {p_s} \ {base starAttach p_s}
  have hOL_open : IsOpen O_L := isOpen_starTailGrow hL_open
  have hOR_open : IsOpen O_R := isOpen_starTailGrow hR_open
  have hOC_open : IsOpen O_C := isOpen_starTailGrow_singleton_sdiff hp_ne_neg
  by_contra hno
  push Not at hno
  have hne_all : ∀ t ∈ Icc a b, γH t ≠ base starAttach p_s := by
    intro t ht hEq
    have hta : t ≠ a := by
      intro h; subst h
      have hrt : r t = p_s := hr_eq t _ (hEq ▸ Reached.baseSeed _ rfl)
      have hgt : (r t : ℂ).im = s := by rw [hrt, hp_im]
      rcases hcross with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith
    have htb : t ≠ b := by
      intro h; subst h
      have hrt : r t = p_s := hr_eq t _ (hEq ▸ Reached.baseSeed _ rfl)
      have hgt : (r t : ℂ).im = s := by rw [hrt, hp_im]
      rcases hcross with ⟨_, h2⟩ | ⟨_, h2⟩ <;> linarith
    exact hno t ⟨lt_of_le_of_ne ht.1 hta.symm, lt_of_le_of_ne ht.2 htb⟩ hEq
  have hpart : ∀ t ∈ Icc a b, γH t ∈ O_L ∨ γH t ∈ O_R ∪ O_C := by
    intro t ht
    rcases lt_trichotomy (r t : ℂ).im s with hlt | heq | hgt
    · exact Or.inl (mem_starTailGrow_iff.mpr ⟨r t, ⟨hr_U₀ t, hlt⟩, hr_reach t⟩)
    · right; right
      have hrt_eq : r t = p_s := eq_of_re_pos_of_im_eq (hr_U₀ t) hp_re (heq.trans hp_im.symm)
      exact ⟨hrt_eq ▸ hr_reach t, hne_all t ht⟩
    · exact Or.inr (Or.inl (mem_starTailGrow_iff.mpr ⟨r t, ⟨hr_U₀ t, hgt⟩, hr_reach t⟩))
  have hdisj : Disjoint (γH ⁻¹' O_L) (γH ⁻¹' (O_R ∪ O_C)) := by
    rw [Set.disjoint_left]
    intro t htL htRC
    obtain ⟨b₁, hb₁, hr₁⟩ := mem_starTailGrow_iff.mp htL
    rcases htRC with htR | htC
    · obtain ⟨b₂, hb₂, hr₂⟩ := mem_starTailGrow_iff.mp htR
      have heq := eq_of_mem_starTailGrow_singleton hr₁ hr₂
      subst heq
      linarith [hb₁.2, hb₂.2]
    · have heq := eq_of_mem_starTailGrow_singleton hr₁ htC.1
      subst heq
      linarith [hb₁.2, hp_im]
  have ha_in : a ∈ Icc a b := left_mem_Icc.mpr hab
  have hb_in : b ∈ Icc a b := right_mem_Icc.mpr hab
  have hne1 : (Icc a b ∩ γH ⁻¹' O_L).Nonempty := by
    rcases hcross with ⟨hga, _⟩ | ⟨_, hgb⟩
    · exact ⟨a, ha_in, mem_starTailGrow_iff.mpr ⟨r a, ⟨hr_U₀ a, hga⟩, hr_reach a⟩⟩
    · exact ⟨b, hb_in, mem_starTailGrow_iff.mpr ⟨r b, ⟨hr_U₀ b, hgb⟩, hr_reach b⟩⟩
  have hne2 : (Icc a b ∩ γH ⁻¹' (O_R ∪ O_C)).Nonempty := by
    rcases hcross with ⟨_, hgb⟩ | ⟨hga, _⟩
    · exact ⟨b, hb_in, Or.inl (mem_starTailGrow_iff.mpr ⟨r b, ⟨hr_U₀ b, hgb⟩, hr_reach b⟩)⟩
    · exact ⟨a, ha_in, Or.inl (mem_starTailGrow_iff.mpr ⟨r a, ⟨hr_U₀ a, hga⟩, hr_reach a⟩)⟩
  obtain ⟨t, -, ht1, ht2⟩ := isPreconnected_Icc (a := a) (b := b)
    (γH ⁻¹' O_L) (γH ⁻¹' (O_R ∪ O_C))
    (hOL_open.preimage hγH_cont) ((hOR_open.union hOC_open).preimage hγH_cont)
    (fun t ht ↦ hpart t ht) hne1 hne2
  exact hdisj.le_bot ⟨ht1, ht2⟩

/-- `HewittStarIndiscreteLoop` is not locally arc connected at `of blownPt`. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    HewittStarIndiscreteLoop := by
  intro hLAC
  let W₀ : Set BaseSpace := starTailGrow rightSemi
  have hW₀_open : IsOpen W₀ := isOpen_starTailGrow isOpen_rightSemi
  have h1W₀ : blownPt ∈ W₀ := Reached.baseSeed (1 : Circle) (by simp [rightSemi])
  obtain ⟨V, hV_open, h1V, hVW₀, hV_arc⟩ :=
    hLAC.exists_open (of blownPt) (proj ⁻¹' W₀) (hW₀_open.preimage continuous_proj) h1W₀
  have htwinV : twin ∈ V := by
    obtain ⟨O, _, rfl⟩ := isOpen_induced_iff.mp hV_open
    exact h1V
  have hne : (⟨of blownPt, h1V⟩ : V) ≠ ⟨twin, htwinV⟩ := fun h ↦ by
    have := congrArg Subtype.val h
    cases this
  obtain ⟨γV, hγV_inj⟩ := hV_arc.exists_injective_path _ _ hne
  let γ : unitInterval → HewittStarIndiscreteLoop := fun t ↦ (γV t).val
  have hγ_inj : Function.Injective γ := fun s t h ↦ hγV_inj (Subtype.ext h)
  have hγ0 : γ 0 = of blownPt := congrArg Subtype.val γV.source
  have hγ1 : γ 1 = twin := congrArg Subtype.val γV.target
  let γH : unitInterval → BaseSpace := proj ∘ γ
  have hγH_cont : Continuous γH := continuous_proj.comp (continuous_subtypeVal.comp γV.continuous)
  have hγH_W₀ : ∀ t, γH t ∈ W₀ := fun t ↦ hVW₀ (γV t).property
  let r : unitInterval → Circle := fun t ↦ (mem_starTailGrow_iff.mp (hγH_W₀ t)).choose
  have hr_U₀ : ∀ t, r t ∈ rightSemi := fun t ↦ (mem_starTailGrow_iff.mp (hγH_W₀ t)).choose_spec.1
  have hr_reach : ∀ t, γH t ∈ starTailGrow {r t} :=
    fun t ↦ (mem_starTailGrow_iff.mp (hγH_W₀ t)).choose_spec.2
  have hr_eq : ∀ t b, γH t ∈ starTailGrow {b} → r t = b :=
    fun t b hb ↦ eq_of_mem_starTailGrow_singleton (hr_reach t) hb
  have hr0 : r 0 = 1 := hr_eq 0 1 (by change proj (γ 0) ∈ _; rw [hγ0]; exact Reached.baseSeed 1 rfl)
  have hr1 : r 1 = 1 := hr_eq 1 1 (by change proj (γ 1) ∈ _; rw [hγ1]; exact Reached.baseSeed 1 rfl)
  let mid : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid_ne0 : mid ≠ 0 := fun h ↦ by
    have : (1 : ℝ) / 2 = 0 := congrArg Subtype.val h
    norm_num at this
  have hmid_ne1 : mid ≠ 1 := fun h ↦ by
    have : (1 : ℝ) / 2 = 1 := congrArg Subtype.val h
    norm_num at this
  have hrmid_ne1 : r mid ≠ 1 := by
    intro hEq
    have hmem : γH mid ∈ starTailGrow {(1 : Circle)} := hEq ▸ hr_reach mid
    rw [starTailGrow_one_eq_singleton] at hmem
    cases hγm : γ mid with
    | of x =>
      have hx : x = blownPt := by
        have : proj (γ mid) = blownPt := hmem
        simpa [hγm, proj] using this
      exact hmid_ne0 (hγ_inj (hγm.trans ((congrArg of hx).trans hγ0.symm)))
    | twin =>
      exact hmid_ne1 (hγ_inj (hγm.trans hγ1.symm))
  have him_mid_ne0 : (r mid : ℂ).im ≠ 0 := fun h0 ↦
    hrmid_ne1 (eq_of_re_pos_of_im_eq (hr_U₀ mid) (by simp) (by simpa using h0))
  have him_mid_bounds : -1 < (r mid : ℂ).im ∧ (r mid : ℂ).im < 1 := by
    have hre : 0 < (r mid : ℂ).re := hr_U₀ mid
    have hsq : (r mid : ℂ).re ^ 2 + (r mid : ℂ).im ^ 2 = 1 := by
      have h := Complex.normSq_eq_norm_sq (r mid : ℂ)
      rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
      nlinarith
    exact ⟨by nlinarith, by nlinarith⟩
  let s : ℝ := (r mid : ℂ).im / 2
  have hs_ne0 : s ≠ 0 := div_ne_zero him_mid_ne0 two_ne_zero
  have hs_lo : -1 < s := by dsimp only [s]; linarith [him_mid_bounds.1]
  have hs_hi : s < 1 := by dsimp only [s]; linarith [him_mid_bounds.2]
  have hp_ne1 : Circle.exp (Real.arcsin s) ≠ (1 : Circle) := fun hEq ↦ hs_ne0 (by
    have := congrArg (fun z : Circle ↦ (z : ℂ).im) hEq
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im, Real.sin_arcsin hs_lo.le hs_hi.le] at this
    simpa using this)
  have hproj_unique : ∀ t : unitInterval,
      γH t = base starAttach (Circle.exp (Real.arcsin s)) →
      γ t = of (base starAttach (Circle.exp (Real.arcsin s))) := by
    intro t hEq
    cases hγt : γ t with
    | of x =>
      have : x = base starAttach (Circle.exp (Real.arcsin s)) := by
        change proj (γ t) = _ at hEq
        simpa [hγt, proj] using hEq
      exact congrArg of this
    | twin =>
      exfalso
      change proj (γ t) = _ at hEq
      rw [hγt] at hEq
      exact hp_ne1 (base_injective hEq).symm
  have h0im : (r 0 : ℂ).im = 0 := by rw [hr0]; simp
  have h1im : (r 1 : ℂ).im = 0 := by rw [hr1]; simp
  have hcross1 : ((r 0 : ℂ).im < s ∧ s < (r mid : ℂ).im) ∨
      (s < (r 0 : ℂ).im ∧ (r mid : ℂ).im < s) := by
    rw [h0im]
    rcases lt_or_gt_of_ne him_mid_ne0 with hlt | hgt
    · exact Or.inr ⟨by dsimp only [s]; linarith, by dsimp only [s]; linarith⟩
    · exact Or.inl ⟨by dsimp only [s]; linarith, by dsimp only [s]; linarith⟩
  have hcross2 : ((r mid : ℂ).im < s ∧ s < (r 1 : ℂ).im) ∨
      (s < (r mid : ℂ).im ∧ (r 1 : ℂ).im < s) := by
    rw [h1im]
    rcases lt_or_gt_of_ne him_mid_ne0 with hlt | hgt
    · exact Or.inl ⟨by dsimp only [s]; linarith, by dsimp only [s]; linarith⟩
    · exact Or.inr ⟨by dsimp only [s]; linarith, by dsimp only [s]; linarith⟩
  obtain ⟨t₁, ht₁, hγ₁⟩ := exists_cut_point_of_cross hγH_cont hr_U₀ hr_reach hr_eq
    hs_lo hs_hi mid.property.1 hcross1
  obtain ⟨t₂, ht₂, hγ₂⟩ := exists_cut_point_of_cross hγH_cont hr_U₀ hr_reach hr_eq
    hs_lo hs_hi mid.property.2 hcross2
  exact (ht₁.2.trans ht₂.1).ne
    (hγ_inj ((hproj_unique t₁ hγ₁).trans (hproj_unique t₂ hγ₂).symm))

/-- `HewittStarIndiscreteLoop` has a closed point, namely `of anchorPt`. -/
theorem hasClosedPoint : HasClosedPoint HewittStarIndiscreteLoop := by
  refine ⟨of anchorPt, ?_⟩
  have hpre : proj ⁻¹' ({anchorPt} : Set BaseSpace) = {of anchorPt} := by
    ext x
    cases x with
    | of y => simp [proj]
    | twin => simp [proj, blownPt_ne_anchorPt]
  rw [← hpre]
  exact isClosed_singleton.preimage continuous_induced_dom

end HewittStarIndiscreteLoop

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.HewittStarIndiscreteTail
section _Consolidated_008

/-!
# Hewitt star indiscrete tail

We first build a regular, Hausdorff, strongly connected, path-connected, locally path-connected,
countably metacompact space `TopologyByExample.HewittStarIndiscreteTail.BaseSpace`: the Hewitt
star condensation over `unitInterval` anchored at `base 1` in which every raw point outside
`{base 0, base 1}` is joined to `base 1` by a copy of
`TopologyByExample.BernsteinNiemytzkiCorkscrew.Space` (no corkscrew end is attached to `base 0`).

We then form `TopologyByExample.HewittStarIndiscreteTail` by blowing up `base 0` into an
indiscrete pair `{of (base 0), twin}` via the induced topology along
`proj : HewittStarIndiscreteTail → BaseSpace` (`of x ↦ x`, `twin ↦ base 0`).

* `of (base 0)` and `twin` are distinct inseparable points, so the space is not T₀.
* Pulling back the topology of the regular, locally path-connected, countably metacompact space
  `BaseSpace` along the surjection `proj` preserves regularity, strong connectedness, path
  connectedness, local path connectedness, and countable metacompactness.
* The space is not completely regular, as it is strongly connected yet separates `of (base 0)`
  from the closed singleton `{of (base 1)}`.
* Because no corkscrew end is attached to `base 0`, every point `base s` (`0 < s < 1/2`)
  separates `base 0` from points of root coordinate `> s` inside the grown neighbourhood `W` of
  `base 0` in `BaseSpace`, and has a unique preimage under `proj`; hence no injective path can
  join `of (base 0)` to `twin`, so the space is neither arc connected nor locally arc connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample

namespace HewittStarIndiscreteTail

open HewittBaseCondensation DoubleJones

/-! ### The regular star-condensed interval base -/

/-- Raw points of the condensation over `unitInterval` outside `{base 0, base 1}`. -/
abbrev Attachable :=
  {x : RawPoint unitInterval // x ≠ .base (0 : unitInterval) ∧ x ≠ .base (1 : unitInterval)}

/-- The attachable raw points have the same cardinality as `unitInterval ⊕ ℝ`. -/
theorem cardinal_attachable : #Attachable = #(unitInterval ⊕ ℝ) := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans (cardinal_rawPoint unitInterval).le
  · exact Cardinal.mk_le_of_injective
      (f := fun i : unitInterval ⊕ ℝ ↦
        (⟨.cork i 0 (Niemytzki.axisPt 0),
          ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩⟩ : Attachable))
      fun _ _ h ↦ by
        have := congrArg Subtype.val h
        cases this
        rfl

/-- A fixed bijection attaching a Bernstein–Niemytzki corkscrew copy to every attachable raw
point. -/
def starEnum : (unitInterval ⊕ ℝ) ≃ Attachable :=
  Classical.choice (Cardinal.eq.mp cardinal_attachable.symm)

/-- The star attachment map: every corkscrew copy `i` joins `(starEnum i).val` at `.pos` to
`.base 1` at `.neg`, never touching `base 0`. -/
def starAttach (i : unitInterval ⊕ ℝ) : RawPoint unitInterval × RawPoint unitInterval :=
  ((starEnum i).val, .base (1 : unitInterval))

/-- The underlying regular star-condensed interval before blowing up `base 0`. -/
abbrev BaseSpace : Type :=
  HewittBaseCondensation.Condensed unitInterval starAttach

/-- The anchor point `base starAttach 1` in `BaseSpace`. -/
def anchorPt : BaseSpace :=
  base starAttach (1 : unitInterval)

/-- The unattached point `base starAttach 0` in `BaseSpace` that will be blown up. -/
def blownPt : BaseSpace :=
  base starAttach (0 : unitInterval)

private theorem blownPt_ne_anchorPt : blownPt ≠ anchorPt := fun h ↦
  zero_ne_one (base_injective h)

private theorem locallyPathConnectedSpace_base : LocallyPathConnectedSpace BaseSpace := by
  let _ : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  infer_instance

private theorem countablyMetacompactSpace_base : CountablyMetacompactSpace BaseSpace :=
  countablyMetacompactSpace_condensed

private theorem stronglyConnectedSpace_base : StronglyConnectedSpace BaseSpace := by
  refine ⟨fun f x y ↦ ?_⟩
  have hnon0 (z : BaseSpace) (hz0 : z ≠ blownPt) : f z = f anchorPt := by
    by_cases hza : z = anchorPt
    · exact congrArg f hza
    · have hne0 : z.toRaw ≠ .base (0 : unitInterval) := fun h ↦ hz0 (Condensed.ext h)
      have hne1 : z.toRaw ≠ .base (1 : unitInterval) := fun h ↦ hza (Condensed.ext h)
      let i := starEnum.symm ⟨z.toRaw, hne0, hne1⟩
      have h := BernsteinNiemytzkiCorkscrew.ideal_values_eq
        (f.comp ⟨copy starAttach i, continuous_copy i⟩)
      change f (copy starAttach i .neg) = f (copy starAttach i .pos) at h
      have hpos : copy starAttach i .pos = z := Condensed.ext (by
        change (starEnum i).val = z.toRaw
        simp [i])
      rw [hpos] at h
      exact h.symm
  have hblown : f blownPt = f anchorPt := by
    let a : ℕ → unitInterval := fun n ↦
      ⟨1 / ((n : ℝ) + 2), by positivity, div_le_one_of_le₀ (by linarith) (by positivity)⟩
    have ha_tend : Tendsto a atTop (𝓝 (0 : unitInterval)) := by
      rw [tendsto_subtype_rng]
      have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      have hinv : Tendsto (fun n : ℕ ↦ ((n : ℝ) + 2)⁻¹) atTop (𝓝 0) :=
        tendsto_inv_atTop_zero.comp h1
      exact hinv.congr fun n ↦ (one_div _).symm
    have hfa : ∀ n : ℕ, f (base starAttach (a n)) = f anchorPt := by
      intro n
      apply hnon0
      intro hEq
      have ha0 : ((a n : unitInterval) : ℝ) = 0 := congrArg Subtype.val (base_injective hEq)
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      dsimp only [a] at ha0
      linarith
    have ht1 : Tendsto (fun n ↦ f (base starAttach (a n))) atTop (𝓝 (f blownPt)) :=
      ((f.continuous.comp continuous_base).tendsto 0).comp ha_tend
    have ht2 : Tendsto (fun n ↦ f (base starAttach (a n))) atTop (𝓝 (f anchorPt)) := by
      simp [hfa]
    exact tendsto_nhds_unique ht1 ht2
  have hconst (z : BaseSpace) : f z = f anchorPt := by
    by_cases hz : z = blownPt
    · exact hz ▸ hblown
    · exact hnon0 z hz
  exact (hconst x).trans (hconst y).symm

private theorem pathPreconnectedSpace_base : PathPreconnectedSpace BaseSpace := by
  refine ⟨fun x y ↦ ?_⟩
  have hjoin (z : BaseSpace) : Joined z anchorPt := by
    by_cases hz0 : z = blownPt
    · subst hz0
      exact ⟨{
        toFun := base starAttach
        continuous_toFun := continuous_base
        source' := rfl
        target' := rfl
      }⟩
    · by_cases hza : z = anchorPt
      · subst hza; exact Joined.refl _
      · have hne0 : z.toRaw ≠ .base (0 : unitInterval) := fun h ↦ hz0 (Condensed.ext h)
        have hne1 : z.toRaw ≠ .base (1 : unitInterval) := fun h ↦ hza (Condensed.ext h)
        let i := starEnum.symm ⟨z.toRaw, hne0, hne1⟩
        obtain ⟨p, _⟩ :=
            BernsteinNiemytzkiCorkscrew.injectivelyPathConnectedSpace.exists_injective_path
          .pos .neg (by intro h; cases h)
        have hpos : copy starAttach i .pos = z := Condensed.ext (by
          change (starEnum i).val = z.toRaw
          simp [i])
        exact ⟨{
          toFun := fun t ↦ copy starAttach i (p t)
          continuous_toFun := (continuous_copy i).comp p.continuous
          source' := by rw [p.source]; exact hpos
          target' := by rw [p.target]; rfl
        }⟩
  exact (hjoin x).trans (hjoin y).symm

end HewittStarIndiscreteTail

/-! ### Blowing up `base 0` into an indiscrete pair -/

/-- The Hewitt star indiscrete tail: `HewittStarIndiscreteTail.BaseSpace` with the single point
`base 0` blown up into an indiscrete pair `{of (base 0), twin}`. -/
inductive HewittStarIndiscreteTail : Type where
  /-- A point copied from `BaseSpace`. -/
  | of (x : HewittStarIndiscreteTail.BaseSpace)
  /-- The twin of `of (base 0)`, inseparable from it. -/
  | twin

namespace HewittStarIndiscreteTail

open HewittBaseCondensation DoubleJones

/-- Projection collapsing the indiscrete pair `{of blownPt, twin}` to `blownPt`. -/
def proj : HewittStarIndiscreteTail → BaseSpace
  | .of x => x
  | .twin => blownPt

instance instTopologicalSpace : TopologicalSpace HewittStarIndiscreteTail :=
  TopologicalSpace.induced proj inferInstance

instance : Nonempty HewittStarIndiscreteTail := ⟨twin⟩

instance : Nontrivial HewittStarIndiscreteTail := ⟨⟨of blownPt, twin, fun h ↦ by cases h⟩⟩

/-- `HewittStarIndiscreteTail` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton HewittStarIndiscreteTail :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

theorem continuous_proj : Continuous proj := continuous_induced_dom

theorem continuous_of : Continuous of :=
  continuous_induced_rng.mpr continuous_id

theorem of_injective : Function.Injective of := fun _ _ h ↦ by cases h; rfl

theorem proj_surjective : Function.Surjective proj := fun x ↦ ⟨of x, rfl⟩

/-- `of blownPt` and `twin` are inseparable, so `HewittStarIndiscreteTail` is not T₀. -/
theorem not_t0Space : ¬T0Space HewittStarIndiscreteTail := by
  intro h
  have hinsep : Inseparable (of blownPt) twin := by
    rw [inseparable_iff_forall_isOpen]
    intro U hU
    obtain ⟨V, _, rfl⟩ := isOpen_induced_iff.mp hU
    rfl
  exact (fun hEq : of blownPt = twin ↦ by cases hEq) hinsep.eq

/-- `HewittStarIndiscreteTail` is regular, inheriting regularity from `BaseSpace` via the
induced topology. -/
theorem regularSpace : RegularSpace HewittStarIndiscreteTail :=
  IsInducing.regularSpace ⟨rfl⟩

/-- `HewittStarIndiscreteTail` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace HewittStarIndiscreteTail := by
  refine ⟨fun f x y ↦ ?_⟩
  have hbase : ∀ u v : BaseSpace, f (of u) = f (of v) :=
    stronglyConnectedSpace_base.apply_eq_apply (f.comp ⟨of, continuous_of⟩)
  have htwin : f twin = f (of blownPt) := by
    have hinsep : Inseparable twin (of blownPt) := by
      rw [inseparable_iff_forall_isOpen]
      intro U hU
      obtain ⟨V, _, rfl⟩ := isOpen_induced_iff.mp hU
      rfl
    exact (hinsep.map f.continuous).eq
  cases x with
  | of u =>
    cases y with
    | of v => exact hbase u v
    | twin => exact (hbase u blownPt).trans htwin.symm
  | twin =>
    cases y with
    | of v => exact htwin.trans (hbase blownPt v)
    | twin => rfl

/-- `HewittStarIndiscreteTail` is not completely regular: it is strongly connected, yet
`of blownPt` does not belong to the closed set `{of anchorPt}`. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace HewittStarIndiscreteTail := by
  intro hCR
  have hcl : IsClosed ({of anchorPt} : Set HewittStarIndiscreteTail) := by
    have hEq : ({of anchorPt} : Set HewittStarIndiscreteTail) = proj ⁻¹' {anchorPt} := by
      ext z
      cases z with
      | of x => simp [proj, of_injective.eq_iff]
      | twin => simp [proj, blownPt_ne_anchorPt]
    rw [hEq]
    exact isClosed_singleton.preimage continuous_proj
  have hnot : of blownPt ∉ ({of anchorPt} : Set HewittStarIndiscreteTail) := fun h ↦
    blownPt_ne_anchorPt (of_injective h)
  obtain ⟨f, hf_cont, hf0, hf1⟩ := hCR.completely_regular (of blownPt) {of anchorPt} hcl hnot
  let g : C(HewittStarIndiscreteTail, ℝ) :=
    ⟨fun z ↦ (f z : ℝ), continuous_subtypeVal.comp hf_cont⟩
  have heq := stronglyConnectedSpace.apply_eq_apply g (of blownPt) (of anchorPt)
  change (f (of blownPt) : ℝ) = (f (of anchorPt) : ℝ) at heq
  rw [hf0, hf1 rfl] at heq
  norm_num at heq

/-- `HewittStarIndiscreteTail` is path connected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace HewittStarIndiscreteTail := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨p⟩ := pathPreconnectedSpace_base.joined (proj x) (proj y)
  let qFun : unitInterval → HewittStarIndiscreteTail :=
    fun t ↦ if t = 0 then x else if t = 1 then y else of (p t)
  have hproj_q : proj ∘ qFun = p := by
    ext t
    dsimp only [Function.comp_def, qFun]
    by_cases h0 : t = 0
    · simp [h0]
    · by_cases h1 : t = 1
      · simp [h1]
      · simp [h0, h1, proj]
  have hq_cont : Continuous qFun := by
    rw [continuous_induced_rng]
    simpa only [hproj_q] using p.continuous
  exact ⟨{
    toFun := qFun
    continuous_toFun := hq_cont
    source' := by simp [qFun]
    target' := by
      have h10 : (1 : unitInterval) ≠ 0 := one_ne_zero
      simp [qFun, h10]
  }⟩

/-- `HewittStarIndiscreteTail` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace HewittStarIndiscreteTail := by
  let _ := locallyPathConnectedSpace_base
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hW_open, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨V, ⟨hV_nhds, hV_pc⟩, hVW⟩ :=
    (LocallyPathConnectedSpace.path_connected_basis (proj x)).mem_iff.mp (hW_open.mem_nhds hxO)
  refine ⟨proj ⁻¹' V, continuous_proj.continuousAt.preimage_mem_nhds hV_nhds, ?_,
    (preimage_mono hVW).trans hOU⟩
  refine ⟨x, show proj x ∈ V from mem_of_mem_nhds hV_nhds, fun y hy ↦ ?_⟩
  obtain ⟨p, hp⟩ := hV_pc.joinedIn (proj x) (mem_of_mem_nhds hV_nhds) (proj y) hy
  let qFun : unitInterval → HewittStarIndiscreteTail :=
    fun t ↦ if t = 0 then x else if t = 1 then y else of (p t)
  have hproj_q : proj ∘ qFun = p := by
    ext t
    dsimp only [Function.comp_def, qFun]
    by_cases h0 : t = 0
    · simp [h0]
    · by_cases h1 : t = 1
      · simp [h1]
      · simp [h0, h1, proj]
  have hq_cont : Continuous qFun := by
    rw [continuous_induced_rng]
    simpa only [hproj_q] using p.continuous
  let q : Path x y :=
    { toFun := qFun
      continuous_toFun := hq_cont
      source' := by simp [qFun]
      target' := by
        have h10 : (1 : unitInterval) ≠ 0 := one_ne_zero
        simp [qFun, h10] }
  refine ⟨q, fun t ↦ ?_⟩
  change proj (qFun t) ∈ V
  have : proj (qFun t) = p t := congrFun hproj_q t
  rw [this]
  exact hp t

/-- `HewittStarIndiscreteTail` is countably metacompact: any countable open cover is the preimage
of a countable open cover of `BaseSpace`, whose point-finite open refinement pulls back directly. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace HewittStarIndiscreteTail := by
  let _ := countablyMetacompactSpace_base
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  have hpre_eq : ∀ u ∈ U, proj ⁻¹' (of ⁻¹' u) = u := by
    intro u hu
    obtain ⟨w, _, rfl⟩ := isOpen_induced_iff.mp (hUo u hu)
    rfl
  let U' : Set (Set BaseSpace) := (fun u ↦ of ⁻¹' u) '' U
  have hU'c : U'.Countable := hUc.image _
  have hU'o : ∀ u' ∈ U', IsOpen u' := by
    rintro _ ⟨u, hu, rfl⟩
    exact (hUo u hu).preimage continuous_of
  have hU'cov : ⋃₀ U' = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨u, hu, hyu⟩ := mem_sUnion.mp (hUcov ▸ mem_univ (of y))
    exact mem_sUnion.mpr ⟨of ⁻¹' u, ⟨u, hu, rfl⟩, hyu⟩
  obtain ⟨V', hV'o, hV'cov, hV'pf, hV'ref⟩ :=
    countablyMetacompactSpace_base.pointFinite_refinement U' hU'c hU'o hU'cov
  let V : Set (Set HewittStarIndiscreteTail) := (fun w ↦ proj ⁻¹' w) '' V'
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨w, hw, rfl⟩
    exact (hV'o w hw).preimage continuous_proj
  · apply eq_univ_of_forall
    intro x
    obtain ⟨w, hw, hxw⟩ := mem_sUnion.mp (hV'cov ▸ mem_univ (proj x))
    exact mem_sUnion.mpr ⟨proj ⁻¹' w, ⟨w, hw, rfl⟩, hxw⟩
  · intro x
    have hfin : {w : V' | proj x ∈ w.val}.Finite := hV'pf (proj x)
    have : Finite {w : V' | proj x ∈ w.val} := hfin.to_subtype
    let f : {v : V | x ∈ v.val} → {w : V' | proj x ∈ w.val} := fun v ↦
      ⟨⟨v.val.property.choose, v.val.property.choose_spec.1⟩, by
        have hv : proj ⁻¹' v.val.property.choose = v.val.val := v.val.property.choose_spec.2
        have hx : x ∈ v.val.val := v.property
        rwa [← hv] at hx⟩
    have hf_inj : Function.Injective f := by
      intro v₁ v₂ hEq
      have hw : v₁.val.property.choose = v₂.val.property.choose :=
        congrArg (fun z : {w : V' | proj x ∈ w.val} ↦ z.val.val) hEq
      apply Subtype.ext
      apply Subtype.ext
      rw [← v₁.val.property.choose_spec.2, ← v₂.val.property.choose_spec.2, hw]
    have : Finite {v : V | x ∈ v.val} := Finite.of_injective f hf_inj
    exact Set.toFinite _
  · rintro _ ⟨w, hw, rfl⟩
    obtain ⟨u', ⟨u, hu, rfl⟩, hwu⟩ := hV'ref w hw
    exact ⟨u, hu, by rw [← hpre_eq u hu]; exact preimage_mono hwu⟩

/-! ### Failure of arc connectedness and local arc connectedness -/

private def starEndTail (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space :=
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  if b then h.choose_spec.choose else h.choose

private theorem isOpen_starEndTail (b : Bool) : IsOpen (starEndTail b) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  cases b
  · exact h.choose_spec.choose_spec.1
  · exact h.choose_spec.choose_spec.2.1

private theorem disjoint_starEndTail : Disjoint (starEndTail false) (starEndTail true) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  exact h.choose_spec.choose_spec.2.2.2.2

private theorem tip_mem_starEndTail_iff (b c : Bool) : tip c ∈ starEndTail b ↔ c = b := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  have hneg : tip false ∈ starEndTail false := h.choose_spec.choose_spec.2.2.1
  have hpos : tip true ∈ starEndTail true := h.choose_spec.choose_spec.2.2.2.1
  have hdisj := disjoint_starEndTail
  cases b <;> cases c
  · simp [hneg]
  · simp [disjoint_right.mp hdisj hpos]
  · simp [disjoint_left.mp hdisj hneg]
  · simp [hpos]

private def starTailGrow (V : Set unitInterval) : Set BaseSpace :=
  grow starAttach V (fun _ ↦ ∅) (fun _ ↦ starEndTail)

private theorem isOpen_starTailGrow {V : Set unitInterval} (hV : IsOpen V) :
    IsOpen (starTailGrow V) :=
  isOpen_grow (fun _ _ h ↦ h) (fun _ b c ↦ tip_mem_starEndTail_iff b c) hV
    (fun _ ↦ isOpen_empty) (fun _ b ↦ isOpen_starEndTail b)

private theorem mem_starTailGrow_iff {V : Set unitInterval} {x : BaseSpace} :
    x ∈ starTailGrow V ↔ ∃ b ∈ V, x ∈ starTailGrow {b} := by
  constructor
  · intro hx
    change Reached starAttach V (fun _ ↦ ∅) (fun _ ↦ starEndTail) x at hx
    induction hx with
    | baseSeed b hb => exact ⟨b, hb, Reached.baseSeed b rfl⟩
    | corkSeed _ _ _ h => exact False.elim h
    | child i k y c _ ht ih =>
      obtain ⟨b, hb, hrb⟩ := ih
      exact ⟨b, hb, Reached.child i k y c hrb ht⟩
  · rintro ⟨b, hb, hrb⟩
    exact grow_mono (singleton_subset_iff.mpr hb) (fun _ ↦ Subset.rfl) (fun _ _ ↦ Subset.rfl) hrb

private theorem eq_of_mem_starTailGrow_singleton {b₁ b₂ : unitInterval} {x : BaseSpace}
    (h₁ : x ∈ starTailGrow {b₁}) (h₂ : x ∈ starTailGrow {b₂}) : b₁ = b₂ := by
  change Reached starAttach {b₁} (fun _ ↦ ∅) (fun _ ↦ starEndTail) x at h₁
  induction h₁ with
  | baseSeed b hb =>
    have hb₁ : b = b₁ := hb
    cases (show Reached starAttach {b₂} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        (base starAttach b) from h₂) with
    | baseSeed _ hb₂ => exact hb₁.symm.trans hb₂
  | corkSeed _ _ _ h => exact False.elim h
  | child i k y c₁ _ ht₁ ih =>
    cases (show Reached starAttach {b₂} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        ⟨.cork i k y⟩ from h₂) with
    | corkSeed _ _ _ h => exact False.elim h
    | child _ _ _ c₂ hp₂ ht₂ =>
      have hc : c₁ = c₂ := by
        cases c₁ <;> cases c₂
        · rfl
        · exact False.elim (disjoint_left.mp disjoint_starEndTail ht₁ ht₂)
        · exact False.elim (disjoint_left.mp disjoint_starEndTail ht₂ ht₁)
        · rfl
      subst hc
      exact ih hp₂

/-- Because no corkscrew end is attached to `base 0`, `starTailGrow {0}` is a singleton. -/
private theorem starTailGrow_zero_eq_singleton :
    starTailGrow {(0 : unitInterval)} = {blownPt} := by
  ext x
  constructor
  · intro hx
    change Reached starAttach {(0 : unitInterval)} (fun _ ↦ ∅) (fun _ ↦ starEndTail) x at hx
    induction hx with
    | baseSeed p hp =>
      have : p = 0 := hp
      exact congrArg (base starAttach) this
    | corkSeed _ _ _ h => exact False.elim h
    | child i k y c _ _ ih =>
      exfalso
      cases c
      · exact blownPt_ne_anchorPt ih.symm
      · exact (starEnum i).property.1 (congrArg Condensed.toRaw ih)
  · rintro rfl
    exact Reached.baseSeed 0 rfl

/-- For any `b₀ ≠ 1`, removing `base starAttach b₀` from `starTailGrow {b₀}` leaves an open set
in `BaseSpace`. -/
private theorem isOpen_starTailGrow_singleton_sdiff {b₀ : unitInterval} (hb₀ : b₀ ≠ 1) :
    IsOpen (starTailGrow {b₀} \ {base starAttach b₀}) := by
  classical
  let S : Set BaseSpace := starTailGrow {b₀} \ {base starAttach b₀}
  refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · have hpre : base starAttach ⁻¹' S = ∅ := by
      ext b
      simp only [S, preimage_sdiff, starTailGrow, preimage_base_grow, Set.mem_sdiff,
        mem_singleton_iff, mem_preimage, base_injective.eq_iff, and_not_self, mem_empty_iff_false]
    rw [hpre]
    exact isOpen_empty
  · have hanchor_not : anchor starAttach i false ∉ starTailGrow {b₀} := by
      intro hmem
      have : (1 : unitInterval) ∈ base starAttach ⁻¹' starTailGrow {b₀} := hmem
      dsimp only [starTailGrow] at this
      rw [preimage_base_grow] at this
      exact hb₀ this.symm
    have hpre_grow : copy starAttach i ⁻¹' starTailGrow {b₀} =
        if anchor starAttach i true ∈ starTailGrow {b₀} then starEndTail true else ∅ := by
      dsimp only [starTailGrow]
      rw [preimage_copy_grow (S := fun _ ↦ ∅) (fun _ _ h ↦ h)
        (fun _ b c ↦ tip_mem_starEndTail_iff b c)]
      ext t
      simp only [empty_union, mem_iUnion]
      constructor
      · rintro ⟨b, hb, ht⟩
        cases b
        · exact (hanchor_not hb).elim
        · simpa [hb] using ht
      · intro ht
        by_cases hpos : anchor starAttach i true ∈
            grow starAttach {b₀} (fun _ ↦ ∅) (fun _ ↦ starEndTail)
        · simp only [hpos, ↓reduceIte] at ht
          exact ⟨true, hpos, ht⟩
        · simp only [hpos, ↓reduceIte] at ht
          exact ht.elim
    have hpre_pt : copy starAttach i ⁻¹' {base starAttach b₀} =
        if anchor starAttach i true = base starAttach b₀ then
          ({DoubleJones.Space.pos} : Set BernsteinNiemytzkiCorkscrew.Space)
        else ∅ := by
      ext t
      cases t with
      | neg =>
        simp only [mem_preimage, mem_singleton_iff]
        split_ifs
        · exact ⟨fun hEq ↦ (hb₀ (base_injective hEq).symm).elim, fun h ↦ by cases h⟩
        · exact ⟨fun hEq ↦ (hb₀ (base_injective hEq).symm).elim, False.elim⟩
      | pos =>
        change anchor starAttach i true = base starAttach b₀ ↔ _
        split_ifs with hEq <;> simp [hEq]
      | point k y =>
        simp only [mem_preimage, mem_singleton_iff]
        split_ifs
        · constructor
          · intro hEq; have := congrArg Condensed.toRaw hEq; cases this
          · intro h; cases h
        · constructor
          · intro hEq; have := congrArg Condensed.toRaw hEq; cases this
          · exact False.elim
    rw [preimage_sdiff, hpre_grow, hpre_pt]
    split_ifs
    · exact (isOpen_starEndTail true).sdiff isClosed_singleton
    · exact (isOpen_starEndTail true).sdiff isClosed_empty
    · exact isOpen_empty.sdiff isClosed_singleton
    · exact isOpen_empty.sdiff isClosed_empty

/-- Cut-point lemma inside `W = starTailGrow {t | (t : ℝ) < 1 / 2}`: any continuous curve in `W`
whose endpoints have roots on opposite sides of `s` (`0 < s < 1/2`) must hit `base starAttach s`. -/
private theorem exists_hit_of_cross {γ : unitInterval → BaseSpace} (hγ_cont : Continuous γ)
    {a c : unitInterval} (hac : a ≤ c)
    (hγ_in : ∀ t ∈ Icc a c, γ t ∈ starTailGrow {u : unitInterval | (u : ℝ) < 1 / 2})
    {s : unitInterval} (hs_lt : (s : ℝ) < 1 / 2)
    {p₁ p₂ : unitInterval}
    (hp₁_reach : γ a ∈ starTailGrow {p₁}) (hp₂_reach : γ c ∈ starTailGrow {p₂})
    (hcross : ((p₁ : ℝ) < (s : ℝ) ∧ (s : ℝ) < (p₂ : ℝ)) ∨
      ((s : ℝ) < (p₁ : ℝ) ∧ (p₂ : ℝ) < (s : ℝ))) :
    ∃ t ∈ Ioo a c, γ t = base starAttach s := by
  let U₀ : Set unitInterval := {u | (u : ℝ) < 1 / 2}
  let L : Set unitInterval := {u | (u : ℝ) < (s : ℝ)}
  let R : Set unitInterval := {u | (s : ℝ) < (u : ℝ) ∧ (u : ℝ) < 1 / 2}
  have hL_open : IsOpen L := isOpen_lt continuous_subtypeVal continuous_const
  have hR_open : IsOpen R :=
    (isOpen_lt continuous_const continuous_subtypeVal).inter
      (isOpen_lt continuous_subtypeVal continuous_const)
  have hs_ne_one : s ≠ 1 := fun hEq ↦ by
    have : (s : ℝ) = 1 := congrArg Subtype.val hEq
    linarith
  let O_L : Set BaseSpace := starTailGrow L
  let O_R : Set BaseSpace := starTailGrow R
  let O_C : Set BaseSpace := starTailGrow {s} \ {base starAttach s}
  have hOL_open : IsOpen O_L := isOpen_starTailGrow hL_open
  have hOR_open : IsOpen O_R := isOpen_starTailGrow hR_open
  have hOC_open : IsOpen O_C := isOpen_starTailGrow_singleton_sdiff hs_ne_one
  by_contra hno
  push Not at hno
  have hp₁U : p₁ ∈ U₀ := by
    obtain ⟨q, hqU, hqr⟩ := mem_starTailGrow_iff.mp (hγ_in a (left_mem_Icc.mpr hac))
    exact (eq_of_mem_starTailGrow_singleton hp₁_reach hqr) ▸ hqU
  have hp₂U : p₂ ∈ U₀ := by
    obtain ⟨q, hqU, hqr⟩ := mem_starTailGrow_iff.mp (hγ_in c (right_mem_Icc.mpr hac))
    exact (eq_of_mem_starTailGrow_singleton hp₂_reach hqr) ▸ hqU
  have hne_all : ∀ t ∈ Icc a c, γ t ≠ base starAttach s := by
    intro t ht hEq
    have hta : t ≠ a := by
      intro h; subst h
      have heq := eq_of_mem_starTailGrow_singleton hp₁_reach (hEq ▸ Reached.baseSeed _ rfl)
      have : (p₁ : ℝ) = (s : ℝ) := congrArg Subtype.val heq
      rcases hcross with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith
    have htc : t ≠ c := by
      intro h; subst h
      have heq := eq_of_mem_starTailGrow_singleton hp₂_reach (hEq ▸ Reached.baseSeed _ rfl)
      have : (p₂ : ℝ) = (s : ℝ) := congrArg Subtype.val heq
      rcases hcross with ⟨_, h2⟩ | ⟨_, h2⟩ <;> linarith
    exact hno t ⟨lt_of_le_of_ne ht.1 hta.symm, lt_of_le_of_ne ht.2 htc⟩ hEq
  have hpart : ∀ t ∈ Icc a c, γ t ∈ O_L ∨ γ t ∈ O_R ∪ O_C := by
    intro t ht
    obtain ⟨q, hqU, hqr⟩ := mem_starTailGrow_iff.mp (hγ_in t ht)
    rcases lt_trichotomy (q : ℝ) (s : ℝ) with hlt | heq | hgt
    · exact Or.inl (mem_starTailGrow_iff.mpr ⟨q, hlt, hqr⟩)
    · exact Or.inr (Or.inr ⟨Subtype.ext heq ▸ hqr, hne_all t ht⟩)
    · exact Or.inr (Or.inl (mem_starTailGrow_iff.mpr ⟨q, ⟨hgt, hqU⟩, hqr⟩))
  have hdisj : Disjoint O_L (O_R ∪ O_C) := by
    rw [Set.disjoint_left]
    intro z hzL hzRC
    obtain ⟨q₁, hq₁L, hr₁⟩ := mem_starTailGrow_iff.mp hzL
    rcases hzRC with hzR | ⟨hzs, _⟩
    · obtain ⟨q₂, hq₂R, hr₂⟩ := mem_starTailGrow_iff.mp hzR
      have hqeq : q₁ = q₂ := eq_of_mem_starTailGrow_singleton hr₁ hr₂
      subst hqeq
      exact lt_asymm hq₁L hq₂R.1
    · have hqeq : q₁ = s := eq_of_mem_starTailGrow_singleton hr₁ hzs
      subst hqeq
      exact lt_irrefl _ (show (q₁ : ℝ) < (q₁ : ℝ) from hq₁L)
  have hconn : IsPreconnected (γ '' Icc a c) :=
    isPreconnected_Icc.image γ hγ_cont.continuousOn
  have hsub : γ '' Icc a c ⊆ O_L ∪ (O_R ∪ O_C) := by
    rintro _ ⟨t, ht, rfl⟩
    exact hpart t ht
  have hneL : (γ '' Icc a c ∩ O_L).Nonempty := by
    rcases hcross with ⟨h1, _⟩ | ⟨_, h2⟩
    · exact ⟨γ a, ⟨a, left_mem_Icc.mpr hac, rfl⟩, mem_starTailGrow_iff.mpr ⟨p₁, h1, hp₁_reach⟩⟩
    · exact ⟨γ c, ⟨c, right_mem_Icc.mpr hac, rfl⟩, mem_starTailGrow_iff.mpr ⟨p₂, h2, hp₂_reach⟩⟩
  have hneR : (γ '' Icc a c ∩ (O_R ∪ O_C)).Nonempty := by
    rcases hcross with ⟨_, h2⟩ | ⟨h1, _⟩
    · exact ⟨γ c, ⟨c, right_mem_Icc.mpr hac, rfl⟩,
        Or.inl (mem_starTailGrow_iff.mpr ⟨p₂, ⟨h2, hp₂U⟩, hp₂_reach⟩)⟩
    · exact ⟨γ a, ⟨a, left_mem_Icc.mpr hac, rfl⟩,
        Or.inl (mem_starTailGrow_iff.mpr ⟨p₁, ⟨h1, hp₁U⟩, hp₁_reach⟩)⟩
  obtain ⟨z, _, hzL, hzRC⟩ :=
    hconn O_L (O_R ∪ O_C) hOL_open (hOR_open.union hOC_open) hsub hneL hneR
  exact Set.disjoint_left.mp hdisj hzL hzRC

/-- No injective continuous path in `HewittStarIndiscreteTail` joins `of blownPt` to `twin`. -/
private theorem no_injective_path_blownPt_twin
    (γ : Path (of blownPt) twin) (hγ_inj : Function.Injective γ) : False := by
  let U₀ : Set unitInterval := {u | (u : ℝ) < 1 / 2}
  have hU₀_open : IsOpen U₀ := isOpen_lt continuous_subtypeVal continuous_const
  let W : Set BaseSpace := starTailGrow U₀
  have hW_open : IsOpen W := isOpen_starTailGrow hU₀_open
  let O : Set HewittStarIndiscreteTail := proj ⁻¹' W
  have hO_open : IsOpen O := hW_open.preimage continuous_proj
  have h0W : blownPt ∈ W := Reached.baseSeed 0 (by norm_num [U₀])
  -- Find `t₁ ∈ (0, 1/2)` with `γ([0, t₁]) ⊆ O`.
  have h0_nhds : γ ⁻¹' O ∈ 𝓝 (0 : unitInterval) :=
    γ.continuous.continuousAt.preimage_mem_nhds (hO_open.mem_nhds (by simpa [O, proj] using h0W))
  obtain ⟨ε₁, hε₁_pos, hε₁_ball⟩ := Metric.mem_nhds_iff.mp h0_nhds
  let r₁ : ℝ := min (ε₁ / 2) (1 / 4)
  have hr₁_pos : 0 < r₁ := lt_min (half_pos hε₁_pos) (by norm_num)
  have hr₁_lt_half : r₁ < 1 / 2 := (min_le_right _ _).trans_lt (by norm_num)
  let t₁ : unitInterval := ⟨r₁, hr₁_pos.le, hr₁_lt_half.le.trans (by norm_num)⟩
  have hγ_left : ∀ t ∈ Icc (0 : unitInterval) t₁, proj (γ t) ∈ W := by
    intro t ht
    have hdist : dist t (0 : unitInterval) < ε₁ := by
      rw [Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero, abs_of_nonneg t.property.1]
      exact (show (t : ℝ) ≤ r₁ from ht.2).trans_lt
        ((min_le_left _ _).trans_lt (half_lt_self hε₁_pos))
    exact hε₁_ball hdist
  have hγ_t₁_ne0 : proj (γ t₁) ≠ blownPt := by
    intro hEq
    cases h : γ t₁ with
    | of x =>
      have hx : x = blownPt := by simpa [h, proj] using hEq
      have h0 : t₁ = 0 := hγ_inj (by rw [h, hx, γ.source])
      have : r₁ = 0 := congrArg Subtype.val h0
      linarith
    | twin =>
      have h1 : t₁ = 1 := hγ_inj (by rw [h, γ.target])
      have : r₁ = 1 := congrArg Subtype.val h1
      linarith
  obtain ⟨p₁, hp₁U, hp₁_reach⟩ :=
    mem_starTailGrow_iff.mp (hγ_left t₁ (right_mem_Icc.mpr t₁.property.1))
  have hp₁_pos : (0 : ℝ) < (p₁ : ℝ) := by
    rcases eq_or_lt_of_le p₁.property.1 with h0 | hpos
    · exfalso
      have hp₁0 : p₁ = 0 := Subtype.ext h0.symm
      rw [hp₁0, starTailGrow_zero_eq_singleton] at hp₁_reach
      exact hγ_t₁_ne0 hp₁_reach
    · exact hpos
  -- Find `t₂ ∈ (1/2, 1)` with `γ([t₂, 1]) ⊆ O`.
  have h1_nhds : γ ⁻¹' O ∈ 𝓝 (1 : unitInterval) :=
    γ.continuous.continuousAt.preimage_mem_nhds (hO_open.mem_nhds (by simpa [O, proj] using h0W))
  obtain ⟨ε₂, hε₂_pos, hε₂_ball⟩ := Metric.mem_nhds_iff.mp h1_nhds
  let r₂ : ℝ := min (ε₂ / 2) (1 / 4)
  have hr₂_pos : 0 < r₂ := lt_min (half_pos hε₂_pos) (by norm_num)
  have hr₂_le : r₂ ≤ 1 / 4 := min_le_right _ _
  let t₂ : unitInterval := ⟨1 - r₂, by linarith, by linarith⟩
  have ht₁_lt_t₂ : t₁ < t₂ := by
    change r₁ < 1 - r₂
    linarith [min_le_right (ε₁ / 2) (1 / 4)]
  have hγ_right : ∀ t ∈ Icc t₂ (1 : unitInterval), proj (γ t) ∈ W := by
    intro t ht
    have hdist : dist t (1 : unitInterval) < ε₂ := by
      rw [Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_one, abs_sub_comm,
        abs_of_nonneg (sub_nonneg.mpr t.property.2)]
      have ht_ge : 1 - r₂ ≤ (t : ℝ) := ht.1
      have hr₂_lt : r₂ < ε₂ := (min_le_left _ _).trans_lt (half_lt_self hε₂_pos)
      linarith
    exact hε₂_ball hdist
  have hγ_t₂_ne0 : proj (γ t₂) ≠ blownPt := by
    intro hEq
    cases h : γ t₂ with
    | of x =>
      have hx : x = blownPt := by simpa [h, proj] using hEq
      have h0 : t₂ = 0 := hγ_inj (by rw [h, hx, γ.source])
      have : 1 - r₂ = 0 := congrArg Subtype.val h0
      linarith
    | twin =>
      have h1 : t₂ = 1 := hγ_inj (by rw [h, γ.target])
      have : 1 - r₂ = 1 := congrArg Subtype.val h1
      linarith
  obtain ⟨p₂, hp₂U, hp₂_reach⟩ :=
    mem_starTailGrow_iff.mp (hγ_right t₂ (left_mem_Icc.mpr t₂.property.2))
  have hp₂_pos : (0 : ℝ) < (p₂ : ℝ) := by
    rcases eq_or_lt_of_le p₂.property.1 with h0 | hpos
    · exfalso
      have hp₂0 : p₂ = 0 := Subtype.ext h0.symm
      rw [hp₂0, starTailGrow_zero_eq_singleton] at hp₂_reach
      exact hγ_t₂_ne0 hp₂_reach
    · exact hpos
  -- Choose a shared positive cut-point `s = min p₁ p₂ / 2`.
  let sv : ℝ := min (p₁ : ℝ) (p₂ : ℝ) / 2
  have hsv_pos : 0 < sv := half_pos (lt_min hp₁_pos hp₂_pos)
  have hsv_lt_p₁ : sv < (p₁ : ℝ) :=
    (half_lt_self (lt_min hp₁_pos hp₂_pos)).trans_le (min_le_left _ _)
  have hsv_lt_p₂ : sv < (p₂ : ℝ) :=
    (half_lt_self (lt_min hp₁_pos hp₂_pos)).trans_le (min_le_right _ _)
  have hsv_lt_half : sv < 1 / 2 := hsv_lt_p₁.trans hp₁U
  let s : unitInterval := ⟨sv, hsv_pos.le, hsv_lt_half.le.trans (by norm_num)⟩
  have h0_reach : proj (γ 0) ∈ starTailGrow {(0 : unitInterval)} := by
    rw [γ.source]; exact Reached.baseSeed 0 rfl
  have h1_reach : proj (γ 1) ∈ starTailGrow {(0 : unitInterval)} := by
    rw [γ.target]; exact Reached.baseSeed 0 rfl
  obtain ⟨u, hu, hγu⟩ := exists_hit_of_cross (s := s) (continuous_proj.comp γ.continuous)
    t₁.property.1 hγ_left hsv_lt_half h0_reach hp₁_reach (Or.inl ⟨hsv_pos, hsv_lt_p₁⟩)
  obtain ⟨v, hv, hγv⟩ := exists_hit_of_cross (s := s) (continuous_proj.comp γ.continuous)
    t₂.property.2 hγ_right hsv_lt_half hp₂_reach h1_reach (Or.inr ⟨hsv_lt_p₂, hsv_pos⟩)
  have hs_ne0 : base starAttach s ≠ blownPt := fun hEq ↦ by
    have : sv = 0 := congrArg Subtype.val (base_injective hEq)
    linarith
  have hpre_unique : ∀ z : HewittStarIndiscreteTail, proj z = base starAttach s →
      z = of (base starAttach s) := by
    intro z hz
    cases z with
    | of x => exact congrArg of hz
    | twin => exact (hs_ne0 hz.symm).elim
  have huv : u = v := hγ_inj ((hpre_unique (γ u) hγu).trans (hpre_unique (γ v) hγv).symm)
  exact (hu.2.trans (ht₁_lt_t₂.trans hv.1)).ne huv

/-- `HewittStarIndiscreteTail` is not arc connected: no injective path joins `of blownPt` to
`twin`. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace HewittStarIndiscreteTail
    := by
  intro hAC
  obtain ⟨γ, hγ_inj⟩ := hAC.exists_injective_path (of blownPt) twin (fun h ↦ by cases h)
  exact no_injective_path_blownPt_twin γ hγ_inj

/-- `HewittStarIndiscreteTail` is not locally arc connected at `of blownPt`: every open
neighbourhood of `of blownPt` also contains `twin`, yet no injective path joins them. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    HewittStarIndiscreteTail := by
  intro hLAC
  obtain ⟨V, hV_open, h0V, _, hV_ac⟩ := hLAC.exists_open (of blownPt) univ
    isOpen_univ (mem_univ _)
  obtain ⟨W, _, rfl⟩ := isOpen_induced_iff.mp hV_open
  have htwinV : twin ∈ proj ⁻¹' W := h0V
  have hne : (⟨of blownPt, h0V⟩ : proj ⁻¹' W) ≠ ⟨twin, htwinV⟩ := fun h ↦ by
    have := congrArg Subtype.val h
    cases this
  obtain ⟨γ_sub, hγ_inj⟩ := hV_ac.exists_injective_path _ _ hne
  let γ : Path (of blownPt) twin := γ_sub.map continuous_subtypeVal
  exact no_injective_path_blownPt_twin γ fun s t h ↦
    hγ_inj (Subtype.ext h)

/-- `HewittStarIndiscreteTail` has a closed point, namely `of anchorPt`. -/
theorem hasClosedPoint : HasClosedPoint HewittStarIndiscreteTail := by
  refine ⟨of anchorPt, ?_⟩
  have hne : blownPt ≠ anchorPt := fun h ↦ by
    have := congrArg Subtype.val (base_injective h)
    norm_num at this
  have hpre : proj ⁻¹' ({anchorPt} : Set BaseSpace) = {of anchorPt} := by
    ext x
    cases x with
    | of y => simp [proj]
    | twin => simp [proj, hne]
  rw [← hpre]
  exact isClosed_singleton.preimage continuous_induced_dom

end HewittStarIndiscreteTail

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.OpenNatHewittStar
section _Consolidated_009

/-!
# The open-natural extension of the Hewitt star condensation over the doubled-sequence circle

Applying `OpenNatExtension` to `HewittStarDoubledCircle` yields a ZFC example of a T₀, non-T₁,
normal, non-completely-normal, ultraconnected (hence strongly connected), arc-connected, locally
path-connected space that is not locally arc connected and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of `HewittStarDoubledCircle`. -/
abbrev OpenNatHewittStar : Type := OpenNatExtension HewittStarDoubledCircle

namespace OpenNatHewittStar

/-- `OpenNatHewittStar` is nonempty. -/
theorem nonempty : Nonempty OpenNatHewittStar := inferInstance

/-- `OpenNatHewittStar` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatHewittStar := inferInstance

/-- `OpenNatHewittStar` is T₀. -/
theorem t0Space : T0Space OpenNatHewittStar := by
  let _ : T1Space HewittStarDoubledCircle := HewittStarDoubledCircle.t1Space
  exact inferInstance

/-- `OpenNatHewittStar` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatHewittStar := inferInstance

/-- `OpenNatHewittStar` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace OpenNatHewittStar := fun h ↦ by
  let _ : CompletelyNormalSpace HewittStarDoubledCircle :=
    OpenNatExtension.completelyNormalSpace_iff.1 h
  let _ : T1Space HewittStarDoubledCircle := HewittStarDoubledCircle.t1Space
  exact HewittStarDoubledCircle.not_t2Space inferInstance

/-- `OpenNatHewittStar` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace OpenNatHewittStar := by
  let _ : InjectivelyPathConnectedSpace HewittStarDoubledCircle
      := HewittStarDoubledCircle.injectivelyPathConnectedSpace
  exact inferInstance

/-- `OpenNatHewittStar` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace OpenNatHewittStar := by
  let _ : LocallyPathConnectedSpace HewittStarDoubledCircle :=
    HewittStarDoubledCircle.locallyPathConnectedSpace
  exact OpenNatExtension.locallyPathConnectedSpace_iff.2 inferInstance

/-- `OpenNatHewittStar` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    OpenNatHewittStar :=
  OpenNatExtension.not_locallyInjectivelyPathConnectedSpace_of_not
    HewittStarDoubledCircle.not_locallyInjectivelyPathConnectedSpace

/-- `OpenNatHewittStar` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatHewittStar :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatHewittStar

end TopologyByExample

end

end _Consolidated_009
