/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.MetricSpace.Polish

/-!
# A rigid nowhere locally compact Polish space

From the product of Baire space with a rigid continuum, delete one point above each
member of a countable dense set of base points. Give the deleted points distinct
second coordinates. Each horizontal slice misses at most one base point, so the
projection is open. A compact neighbourhood in the product subspace would give a
compact neighbourhood in Baire space.

A homeomorphism between two full vertical fibers fixes the second coordinate by
rigidity. Baire category makes the points lying on full fibers, with images also on
full fibers, dense. Continuity now gives vertical-coordinate preservation everywhere.
The induced homeomorphism of the base preserves each deleted point's unique second
coordinate. It therefore fixes a dense set of base points.

Dijkstra, *A rigid space whose square is the Hilbert space*, Proc. Amer. Math. Soc.
93 (1985), 118–120, gives another example: a compact neighbourhood in his space
would yield one in its square. The proof here uses the project's rigid dendrite.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
noncomputable section

/-- Baire space `ℕ → ℕ`. -/
public abbrev B := ℕ → ℕ
variable {D : Type} [TopologicalSpace D]
/-- Punctured product `(B × D) \ {(b n, d n) | n : ℕ}`. -/
public abbrev X (b : ℕ → B) (d : ℕ → D) := (range fun n ↦ (b n,d n))ᶜ
private abbrev first {b : ℕ → B} {d : ℕ → D} (x : X b d) := x.val.1
private abbrev second {b : ℕ → B} {d : ℕ → D} (x : X b d) := x.val.2

private theorem regularBase (b : ℕ → B) : Dense (range b)ᶜ := by
  have hn : NowhereLocallyCompactSpace B := PolishSpaces.piNat_nowhereLocallyCompact
    (X := ℕ) (fun h ↦ Infinite.not_finite <| finite_of_compact_of_discrete (X := ℕ))
  have hd (n : ℕ) : Dense ({b n}ᶜ : Set B) :=
    dense_compl_singleton_iff_not_open.2 fun ho ↦ by
      have he := hn.out _ (isCompact_singleton (x := b n))
      simp [ho.interior_eq] at he
  have h := dense_iInter_of_isOpen (fun n ↦ isOpen_compl_singleton (x := b n)) hd
  simpa only [← compl_iUnion, iUnion_singleton_eq_range] using h

private theorem open_first (b : ℕ → B) (d : ℕ → D) (hd : Injective d) :
    IsOpenMap (first (b := b) (d := d)) := by
  intro S hS
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hS
  obtain ⟨U,V,hU,_,h1,h2,hUV⟩ := isOpen_prod_iff.1 hW x.val.1 x.val.2 hx
  let F := {z : B | (z, x.val.2) ∈ range fun n ↦ (b n, d n)}
  have hF : F.Subsingleton := by
    rintro _ ⟨n, hn⟩ _ ⟨m, hm⟩
    have he := hd ((congrArg Prod.snd hn).trans (congrArg Prod.snd hm).symm)
    subst m
    exact (congrArg Prod.fst hn).symm.trans (congrArg Prod.fst hm)
  have hxo : x.val.1 ∈ Fᶜ := x.property
  apply mem_of_superset (inter_mem (hU.mem_nhds h1) (hF.finite.isClosed.isOpen_compl.mem_nhds hxo))
  rintro z ⟨hz, he⟩
  exact ⟨⟨(z,x.val.2), he⟩, hUV ⟨hz,h2⟩, rfl⟩

private def row {b : ℕ → B} {d : ℕ → D} (q : B) (hq : q ∉ range b) (z : D) : X b d :=
  ⟨(q,z), fun ⟨n, hn⟩ ↦ hq ⟨n, congrArg Prod.fst hn⟩⟩

private theorem row_cont {b : ℕ → B} {d : ℕ → D} (q : B) (hq : q ∉ range b) :
    Continuous (row (d := d) q hq) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

private def refPt {b : ℕ → B} {d : ℕ → D} (o : D) (ho : o ∉ range d) (q : B) : X b d :=
  ⟨(q,o), fun ⟨n, hn⟩ ↦ ho ⟨n, congrArg Prod.snd hn⟩⟩

private theorem ref_cont {b : ℕ → B} {d : ℕ → D} (o : D) (ho : o ∉ range d) :
    Continuous (refPt (b := b) o ho) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem preserve_base {b : ℕ → B} {d : ℕ → D} (hd : Injective d)
    [PreconnectedSpace D] (o : D) (ho : o ∉ range d) (h : X b d ≃ₜ X b d) :
    ∀ x : X b d, first (h x) = first (h (refPt o ho (first x))) := by
  have hp : Continuous (first (b := b) (d := d)) := continuous_fst.comp continuous_subtypeVal
  let C := first (b := b) (d := d) ⁻¹' (range b)ᶜ
  have hc : Dense C := (regularBase b).preimage (open_first b d hd)
  apply congrFun (Continuous.ext_on hc (hp.comp h.continuous)
    ((hp.comp h.continuous).comp ((ref_cont o ho).comp hp)) ?_)
  intro x hx
  exact TotallyDisconnectedSpace.eq_of_continuous _ ((hp.comp h.continuous).comp
    (row_cont (d := d) (first x) hx)) (second x) o

private theorem vertical_at {b : ℕ → B} {d : ℕ → D} [PreconnectedSpace D] [RigidSpace D]
    (h : X b d ≃ₜ X b d) (x : X b d)
    (a : first x ∉ range b) (a' : first (h x) ∉ range b) : second (h x) = second x := by
  let i := row (d := d) (first x) a
  let j := row (d := d) (first (h x)) a'
  have hi := row_cont (d := d) (first x) a
  have hj := row_cont (d := d) (first (h x)) a'
  have hp : Continuous (first (b := b) (d := d)) := continuous_fst.comp continuous_subtypeVal
  have hs : Continuous (second (b := b) (d := d)) := continuous_snd.comp continuous_subtypeVal
  let f (z : D) := second (h (i z))
  let g (z : D) := second (h.symm (j z))
  have ef (z : D) : j (f z) = h (i z) := by
    apply Subtype.ext
    refine Prod.ext ?_ rfl
    exact TotallyDisconnectedSpace.eq_of_continuous _ ((hp.comp h.continuous).comp hi) (second x) z
  have eg (z : D) : i (g z) = h.symm (j z) := by
    apply Subtype.ext
    refine Prod.ext ?_ rfl
    have e := TotallyDisconnectedSpace.eq_of_continuous _ ((hp.comp h.symm.continuous).comp hj)
      (second (h x)) z
    change first (h.symm (h x)) = _ at e
    change first x = first (h.symm (j z))
    rw [h.symm_apply_apply] at e
    exact e
  let H : D ≃ₜ D := {
    toFun := f, invFun := g
    left_inv := fun z ↦ by change second (h.symm (j (f z))) = z; rw [ef, h.symm_apply_apply]; rfl
    right_inv := fun z ↦ by change second (h (i (g z))) = z; rw [eg, h.apply_symm_apply]; rfl
    continuous_toFun := (hs.comp h.continuous).comp hi
    continuous_invFun := (hs.comp h.symm.continuous).comp hj }
  exact congrArg (fun e : D ≃ₜ D ↦ e (second x)) (RigidSpace.out H)

private theorem vertical {b : ℕ → B} {d : ℕ → D} [PreconnectedSpace D]
    [T2Space D] [RigidSpace D] [BaireSpace (X b d)] (hd : Injective d) (h : X b d ≃ₜ X b d) :
    ∀ x, second (h x) = second x := by
  let C := first (b := b) (d := d) ⁻¹' (range b)ᶜ
  have hp : Continuous (first (b := b) (d := d)) := continuous_fst.comp continuous_subtypeVal
  have hs : Continuous (second (b := b) (d := d)) := continuous_snd.comp continuous_subtypeVal
  have hc : Dense C := (regularBase b).preimage (open_first b d hd)
  have hg : IsGδ C := (countable_range b).isGδ_compl.preimage hp
  have H : Dense (C ∩ h ⁻¹' C) := Dense.inter_of_Gδ hg (hg.preimage h.continuous) hc
    (hc.preimage h.isOpenMap)
  exact congrFun (Continuous.ext_on H (hs.comp h.continuous) hs
    fun x hx ↦ vertical_at h x hx.1 hx.2)

private theorem rigid {b : ℕ → B} {d : ℕ → D} [PreconnectedSpace D] [T2Space D]
    [RigidSpace D] [BaireSpace (X b d)] (hd : Injective d) (hb : Dense (range b))
    (o : D) (ho : o ∉ range d) : RigidSpace (X b d) := by
  constructor
  intro h
  let k (h : X b d ≃ₜ X b d) (q : B) := first (h (refPt o ho q))
  have hp : Continuous (first (b := b) (d := d)) := continuous_fst.comp continuous_subtypeVal
  have hk (h : X b d ≃ₜ X b d) : Continuous (k h) := (hp.comp h.continuous).comp (ref_cont o ho)
  have hh (h : X b d ≃ₜ X b d) (x : X b d) : first (h x) = k h (first x) :=
    preserve_base hd o ho h x
  have hi (h : X b d ≃ₜ X b d) (q : B) : k h.symm (k h q) = q := by
    simpa [k, refPt] using (hh h.symm (h (refPt o ho q))).symm
  have fixed (n : ℕ) : k h (b n) = b n := by
    by_contra hn
    have hm : (k h (b n), d n) ∈ (X b d : Set (B × D)) := by
      rintro ⟨m, hm⟩
      obtain rfl : m = n := hd (congrArg Prod.snd hm)
      exact hn (congrArg Prod.fst hm).symm
    let z : X b d := ⟨_, hm⟩
    have h1 : first (h.symm z) = b n := (hh _ _).trans (hi _ _)
    have h2 : second (h.symm z) = d n := vertical hd h.symm z
    exact (h.symm z).property ⟨n, (Prod.ext h1 h2).symm⟩
  have H : k h = id := Continuous.ext_on hb (hk _) continuous_id
    (by rintro _ ⟨n,rfl⟩; exact fixed n)
  apply Homeomorph.ext
  intro x
  apply Subtype.ext
  exact Prod.ext ((hh _ _).trans (congrFun H _)) (vertical hd h x)

/-- Chosen injective sequence in `RigidDendrite` avoiding one point. -/
public noncomputable def fiberSeq : ℕ → RigidDendrite :=
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have : Infinite RigidDendrite := infinite_univ_iff.1
    (IsPreconnected.infinite_of_nontrivial isPreconnected_univ nontrivial_univ)
  fun n ↦ Infinite.natEmbedding RigidDendrite (n + 1)

private noncomputable def fiberAvoid : RigidDendrite :=
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have : Infinite RigidDendrite := infinite_univ_iff.1
    (IsPreconnected.infinite_of_nontrivial isPreconnected_univ nontrivial_univ)
  Infinite.natEmbedding RigidDendrite 0

private theorem fiberSeq_injective : Injective fiberSeq := by
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have : Infinite RigidDendrite := infinite_univ_iff.1
    (IsPreconnected.infinite_of_nontrivial isPreconnected_univ nontrivial_univ)
  exact (Infinite.natEmbedding RigidDendrite).injective.comp Nat.succ_injective

private theorem fiberAvoid_notMem : fiberAvoid ∉ range fiberSeq := by
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have : Infinite RigidDendrite := infinite_univ_iff.1
    (IsPreconnected.infinite_of_nontrivial isPreconnected_univ nontrivial_univ)
  rintro ⟨n, hn⟩
  exact Nat.succ_ne_zero n ((Infinite.natEmbedding RigidDendrite).injective hn)

private theorem exists_dense_baire_seq : ∃ b : ℕ → B, Dense (range b) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense B
  have : Countable S := hSc.to_subtype
  have : Infinite S := hSd.infinite.to_subtype
  obtain ⟨u⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  exact ⟨Subtype.val ∘ u, by simpa [range_comp, u.surjective.range_eq] using hSd⟩

/-- Chosen dense sequence in Baire space `ℕ → ℕ`. -/
public noncomputable def baseSeq : ℕ → B := exists_dense_baire_seq.choose

private theorem baseSeq_dense : Dense (range baseSeq) := exists_dense_baire_seq.choose_spec

/-- The product of Baire space and the rigid dendrite with one point deleted above each member
of a countable dense set of base points, at distinct vertical coordinates. -/
public abbrev Space : Type := X baseSeq fiberSeq

/-- `Space` is Polish. -/
public theorem polishSpace : PolishSpace Space := by
  have : PolishSpace RigidDendrite := RigidDendrite.polishSpace
  exact (countable_range _).isGδ_compl.polishSpace

/-- `Space` is separable. -/
public theorem separableSpace : SeparableSpace Space :=
  let := polishSpace; inferInstance

/-- `Space` is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  let := polishSpace; inferInstance

/-- `Space` is nowhere locally compact. -/
public theorem nowhereLocallyCompactSpace : NowhereLocallyCompactSpace Space := by
  have hn := PolishSpaces.piNat_nowhereLocallyCompact (X := ℕ)
    (fun h ↦ Infinite.not_finite <| finite_of_compact_of_discrete (X := ℕ))
  constructor
  intro K hK
  have hp : Continuous (first (b := baseSeq) (d := fiberSeq)) :=
    continuous_fst.comp continuous_subtypeVal
  have hi := isOpenMap_iff_image_interior.1 (open_first baseSeq fiberSeq fiberSeq_injective) K
  rw [hn.out _ (hK.image hp)] at hi
  exact eq_empty_iff_forall_notMem.2 fun x hx ↦ hi (mem_image_of_mem _ hx)

/-- `Space` is rigid. -/
public theorem rigidSpace : RigidSpace Space := by
  have : PolishSpace Space := polishSpace
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  exact rigid fiberSeq_injective baseSeq_dense fiberAvoid fiberAvoid_notMem

/-- `Space` is nonempty. -/
public theorem nonemptySpace : Nonempty Space := ⟨refPt fiberAvoid fiberAvoid_notMem 0⟩

/-- `Space` is not discrete. -/
public theorem not_discreteTopology : ¬ DiscreteTopology Space := by
  intro hd
  obtain ⟨x⟩ := nonemptySpace
  have := nowhereLocallyCompactSpace
  exact (PolishSpaces.locallyCompact_nowhereLocallyCompact_isEmpty (X := Space)).false x

/-- `Space` is not connected, because it projects onto Baire space. -/
public theorem not_preconnectedSpace : ¬ PreconnectedSpace Space := by
  intro h
  have : ConnectedSpace Space := ⟨nonemptySpace⟩
  let U : Set Space := {x | first x 0 = 0}
  have hUcl : IsClopen U :=
    (isClopen_discrete ({0} : Set ℕ)).preimage
      ((continuous_apply (0 : ℕ)).comp (continuous_fst.comp continuous_subtypeVal))
  have hne : U.Nonempty := ⟨refPt fiberAvoid fiberAvoid_notMem (fun _ ↦ 0), rfl⟩
  have hnu : U ≠ univ := fun hu ↦ by
    have h1 : refPt fiberAvoid fiberAvoid_notMem (fun _ ↦ 1) ∈ U := hu.symm ▸ trivial
    exact Nat.one_ne_zero h1
  exact hnu (IsClopen.eq_univ hUcl hne)

/-- A rigid, nowhere locally compact, nonempty Polish space. -/
public theorem exists_example : ∃ (T : Type) (_ : TopologicalSpace T),
    PolishSpace T ∧ NowhereLocallyCompactSpace T ∧ RigidSpace T ∧ Nonempty T :=
  ⟨Space, inferInstance, polishSpace, nowhereLocallyCompactSpace, rigidSpace, nonemptySpace⟩

end
end TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
