/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.Covering.Quotient
import Mathlib.Topology.Homotopy.Lifting
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.SpecializationContractions

/-!
# A finite space with torsion and nonabelian fundamental group

Use the nonempty face poset of the join of three copies of the symmetric
group on three letters. A face contains at most one vertex of each colour.
Translation of all labels by a group element gives a covering over the
orbit space. Indeed no nonidentity translate of a face can have a common
extension with the original face.

Join a fixed vertex to each translate by a path using only two colours.
The projected loops realize every group element under monodromy. For a
transposition, concatenating the path with its translate gives a closed
lift of the square. It contracts in the cone obtained by allowing one
fixed vertex of the third colour. Thus the projected loop has order two.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.JoinCover

open FrontierMined Topology.IsUpperSet

private abbrev G := Equiv.Perm (Fin 3)

@[ext] private structure Face where
  pts : Set (Fin 3 × G)
  ne : pts.Nonempty
  single : ∀ i g h, (i, g) ∈ pts → (i, h) ∈ pts → g = h

private instance : Finite Face := Finite.of_injective Face.pts (fun _ _ h ↦ Face.ext h)
private instance : PartialOrder Face := PartialOrder.lift Face.pts fun _ _ h ↦ Face.ext h
private instance : TopologicalSpace Face := Topology.upperSet _
private instance : Topology.IsUpperSet Face := ⟨rfl⟩

private def shift (g : G) (x : Face) : Face where
  pts := {p | (p.1, g⁻¹ * p.2) ∈ x.pts}
  ne := by
    obtain ⟨⟨i, a⟩, ha⟩ := x.ne
    exact ⟨(i, g * a), by simp [ha]⟩
  single i a b ha hb := mul_left_cancel (x.single i (g⁻¹ * a) (g⁻¹ * b) ha hb)

private instance : MulAction G Face where
  smul := shift
  one_smul x := by
    apply Face.ext
    ext ⟨i, g⟩
    change (i, (1 : G)⁻¹ * g) ∈ x.pts ↔ _
    simp
  mul_smul g h x := by
    apply Face.ext
    ext ⟨i, a⟩
    change (i, (g * h)⁻¹ * a) ∈ x.pts ↔ (i, h⁻¹ * (g⁻¹ * a)) ∈ x.pts
    simp [mul_assoc]

private theorem monotone_shift (g : G) : Monotone (fun x : Face ↦ g • x) :=
  fun _ _ h _ ha ↦ h ha

private instance : ContinuousConstSMul G Face where
  continuous_const_smul g := continuous_def.mpr fun _ hu ↦ isOpen_iff_isUpperSet.mpr
    fun _ _ h hx ↦ isOpen_iff_isUpperSet.mp hu (monotone_shift g h) hx

private abbrev X := Quotient (MulAction.orbitRel G Face)
private def q : Face → X := Quotient.mk _

private theorem free (g : G) (x y : Face) (h : x ≤ y) (k : g • x ≤ y) : g = 1 := by
  obtain ⟨⟨i, a⟩, ha⟩ := x.ne
  have hg : (i, g * a) ∈ (g • x).pts := by
    change (i, g⁻¹ * (g * a)) ∈ x.pts
    simpa using ha
  exact mul_right_cancel ((y.single i _ _ (k hg) (h ha)).trans (one_mul _).symm)

private theorem cover : IsQuotientCoveringMap q G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  toContinuousConstSMul := inferInstance
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    have ho : IsOpen (Ici x) := isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
    refine ⟨_, ho.mem_nhds self_mem_Ici, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hx⟩
    exact free g x (g • y) hx (monotone_shift g hy)

private def vertex (i : Fin 3) (g : G) : Face where
  pts := {(i, g)}
  ne := singleton_nonempty _
  single _ _ _ ha hb := congrArg Prod.snd ((mem_singleton_iff.mp ha).trans
    (mem_singleton_iff.mp hb).symm)

private def addVertex (x : Face) (i : Fin 3) (g : G)
    (h : ∀ a, (i, a) ∈ x.pts → a = g) : Face where
  pts := insert (i, g) x.pts
  ne := ⟨_, mem_insert _ _⟩
  single := by
    intro k a b ha hb
    rcases ha with ha | ha
    · cases ha
      rcases hb with hb | hb
      · cases hb; rfl
      · exact (h _ hb).symm
    · rcases hb with hb | hb
      · cases hb; exact h _ ha
      · exact x.single _ _ _ ha hb


private def base : Set Face := {x | ∀ g : G, (2, g) ∉ x.pts}
private def cone : Set Face := {x | ∀ g : G, (2, g) ∈ x.pts → g = 1}

private def apex : cone :=
  ⟨vertex 2 1, fun _ h ↦ congrArg Prod.snd (mem_singleton_iff.mp h)⟩

private def raise (x : cone) : cone :=
  ⟨addVertex x.val 2 1 x.property, fun _ h ↦ h.elim
    (fun e ↦ congrArg Prod.snd e) (x.property _)⟩

private theorem spec {s : Set Face} {x y : s} : x ⤳ y ↔ y.val ≤ x.val :=
  (subtype_specializes_iff _ _).trans specializes_iff_le

private instance : ContractibleSpace cone := by
  have hc : Continuous raise := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_specializes.mpr ?_
    intro x y h hy
    refine (spec.mpr (show (raise y).val ≤ (raise x).val from ?_)).mem_open hu hy
    exact insert_subset_insert (spec.mp h)
  let f : C(cone, cone) := ⟨raise, hc⟩
  refine (contractible_iff_id_nullhomotopic cone).mpr ⟨apex, ?_⟩
  apply ContinuousMap.Homotopic.trans (g := f)
  · symm
    exact SpecializationContractions.homotopic_of_specializes fun x ↦
      spec.mpr (subset_insert _ _)
  · exact SpecializationContractions.homotopic_of_specializes fun x ↦
      spec.mpr (singleton_subset_iff.mpr (mem_insert _ _))

private def v (g : G) : base :=
  ⟨vertex 0 g, by simp [base, vertex]⟩

private def w : base := ⟨vertex 1 1, by simp [base, vertex]⟩

private theorem joined (g : G) : Joined (v g) w := by
  let e : base := ⟨addVertex w.val 0 g (by simp [w, vertex]), by
    simp [base, addVertex, w, vertex]⟩
  have ha : e ⤳ v g := spec.mpr (singleton_subset_iff.mpr (mem_insert _ _))
  have hb : e ⤳ w := spec.mpr (subset_insert _ _)
  exact (ha.joinedIn (F := univ) trivial trivial).joined.symm.trans
    (hb.joinedIn (F := univ) trivial trivial).joined

private def up (g : G) (x : base) : cone :=
  ⟨g • x.val, fun a h ↦ (x.property (g⁻¹ * a) h).elim⟩

private theorem up_cont (g : G) : Continuous (up g) :=
  ((continuous_const_smul g).comp continuous_subtypeVal).subtype_mk _

private def π : C(cone, X) := ⟨fun x ↦ q x.val,
  cover.isCoveringMap.continuous.comp continuous_subtypeVal⟩

private def b := q (v 1).val

private theorem up_vertex (g h : G) : up g (v h) = up (g*h) (v 1) := by
  apply Subtype.ext
  change g • (vertex 0 h) = (g*h) • (vertex 0 1)
  rw [mul_smul]
  congr 1
  apply Face.ext
  ext ⟨i, a⟩
  change (i, a) ∈ (vertex 0 h).pts ↔ (i, h⁻¹ * a) ∈ (vertex 0 1).pts
  simp [vertex, inv_mul_eq_one, eq_comm]

private theorem up_base (g : G) : b = π (up g (v 1)) := (cover.map_smul g).symm


private noncomputable def walk (g : G) : Path (v 1) (v g) :=
  ((joined 1).trans (joined g).symm).somePath

private def out : C(base, X) :=
  ⟨fun x ↦ q x.val, cover.isCoveringMap.continuous.comp continuous_subtypeVal⟩

private theorem out_vertex (g : G) : b = out (v g) := by
  have he := congrArg π (up_vertex 1 g)
  rw [one_mul] at he
  exact ((up_base g).trans he.symm).trans (cover.map_smul 1)

private noncomputable def loop (g : G) : Path b b :=
  ((walk g).map out.continuous).cast rfl (out_vertex g)

private noncomputable def lift (g : G) : FundamentalGroup X b :=
  FundamentalGroup.fromPath (.mk (loop g))

private noncomputable def φ : FundamentalGroup X b →* Gᵐᵒᵖ :=
  cover.fundamentalGroupToMulOpposite ⟨(v 1).val, rfl⟩

private theorem image (g : G) : φ (lift g) = MulOpposite.op g := by
  let γ : C(unitInterval, Face) :=
    ⟨fun t ↦ (walk g t).val, continuous_subtypeVal.comp (walk g).continuous⟩
  refine cover.fundamentalGroupToMulOpposite_apply_mk_eq (Γ := γ) (γ := loop g)
    (e := ⟨(v 1).val, rfl⟩) rfl (congrArg Subtype.val (walk g).source) ?_
  have h := congrArg Subtype.val (up_vertex 1 g)
  change (1 : G) • (v g).val = (1*g) • (v 1).val at h
  rw [one_mul, one_smul] at h
  exact (congrArg Subtype.val (walk g).target).trans h

private theorem square (g : G) (h : g * g = 1) : lift g ^ 2 = 1 := by
  let a := up 1 (v 1)
  let d := up g (v 1)
  have e : d = up 1 (v g) := by simpa [d] using (up_vertex 1 g).symm
  have e' : a = up g (v g) := by rw [up_vertex, h]
  let p : Path a d := ((walk g).map (up_cont 1)).cast rfl e
  let r : Path d a := ((walk g).map (up_cont g)).cast rfl e'
  have hp : (p.map π.continuous).cast (up_base 1) (up_base g) = loop g := by
    ext t
    exact cover.map_smul 1
  have hr : (r.map π.continuous).cast (up_base g) (up_base 1) = loop g := by
    ext t
    exact cover.map_smul g
  have hh : Path.Homotopic (p.trans r) (Path.refl a) :=
    SimplyConnectedSpace.paths_homotopic _ _
  have hm : Path.Homotopic (((p.trans r).map π.continuous).cast (up_base 1) (up_base 1))
      (((Path.refl a).map π.continuous).cast (up_base 1) (up_base 1)) := hh.map π
  rw [Path.map_trans, Path.cast_trans _ _ (up_base 1) (up_base g) (up_base 1), hp, hr] at hm
  have hrfl : ((Path.refl a).map π.continuous).cast (up_base 1) (up_base 1) = Path.refl b := by
    ext t
    exact (up_base 1).symm
  rw [hrfl] at hm
  rw [pow_two]
  exact congrArg FundamentalGroup.fromPath (Path.Homotopic.Quotient.eq.mpr hm)

private def s : G := Equiv.swap 0 1
private def t : G := Equiv.swap 1 2

private theorem torsion : ¬TorsionFreeFundamentalGroupSpace X := by
  intro h
  have he := h.out b (lift s) 2 (by decide) (square s (by decide))
  have hh := image s
  rw [he, map_one] at hh
  exact (show (1 : G) ≠ s by decide) (congrArg MulOpposite.unop hh)

private theorem nonabelian : ¬AbelianFundamentalGroupSpace X := by
  intro h
  have he := congrArg φ (h.out b (lift s) (lift t))
  rw [map_mul, map_mul, image, image] at he
  exact (show t * s ≠ s * t by decide) (congrArg MulOpposite.unop he)


private instance : PSpace X where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    exact isOpen_iInter hu

private instance : ScatteredSpace X where
  eq_empty_of_preperfect S h := by
    by_contra hs
    obtain ⟨a, ha⟩ := ne_empty_iff_nonempty.mp hs
    obtain ⟨b, rfl⟩ := cover.surjective a
    obtain ⟨x, hx, hm⟩ := (Set.toFinite (q ⁻¹' S)).exists_maximal ⟨b, ha⟩
    have ho : IsOpen (q '' Ici x) := cover.isOpenQuotientMap.isOpenMap _
      (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x))
    obtain ⟨_, ⟨⟨y, hy, rfl⟩, hys⟩, ne⟩ := accPt_iff_nhds.mp (h (q x) hx) _
      (ho.mem_nhds (mem_image_of_mem q self_mem_Ici))
    exact ne (congrArg q (le_antisymm (hm hys hy) hy))

private theorem small : #X < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

public section

/-- TBE-OP-8642. Finite, with torsion in the fundamental group. -/
theorem op8642 : Curated100Frontier8642 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-8899. Finite, with nonabelian fundamental group. -/
theorem op8899 : Curated100Frontier8899 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-9461. A countable dispersion set and torsion in the fundamental group. -/
theorem op9461 : Curated100Frontier9461 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-9738. Countable, with torsion in the fundamental group. -/
theorem op9738 : Curated100Frontier9738 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10145. Size below the continuum, with torsion in the fundamental group. -/
theorem op10145 : Curated100Frontier10145 :=
  ⟨X, inferInstance, small, torsion⟩

/-- TBE-OP-10147. A $P$-space, with torsion in the fundamental group. -/
theorem op10147 : Curated100Frontier10147 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10149. Size below the continuum, with nonabelian fundamental group. -/
theorem op10149 : Curated100Frontier10149 :=
  ⟨X, inferInstance, small, nonabelian⟩

/-- TBE-OP-10151. A $P$-space, with nonabelian fundamental group. -/
theorem op10151 : Curated100Frontier10151 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10153. Nonabelian fundamental group, not admitting a nontrivial convergent sequence. -/
theorem op10153 : Curated100Frontier10153 :=
  ⟨X, inferInstance, nonabelian, CompactHausdorff.finite_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10159. No nontrivial convergent sequence, with torsion in the fundamental group. -/
theorem op10159 : Curated100Frontier10159 :=
  ⟨X, inferInstance, CompactHausdorff.finite_not_hasNontrivialConvergentSequence, torsion⟩

/-- TBE-OP-10181. Alexandrov, with torsion in the fundamental group. -/
theorem op10181 : Curated100Frontier10181 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10183. Anticompact, with torsion in the fundamental group. -/
theorem op10183 : Curated100Frontier10183 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10184. Alexandrov, with nonabelian fundamental group. -/
theorem op10184 : Curated100Frontier10184 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10185. Anticompact, with nonabelian fundamental group. -/
theorem op10185 : Curated100Frontier10185 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10187. Countable, with nonabelian fundamental group. -/
theorem op10187 : Curated100Frontier10187 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10507. Noetherian, with torsion in the fundamental group. -/
theorem op10507 : Curated100Frontier10507 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10509. Noetherian, with nonabelian fundamental group. -/
theorem op10509 : Curated100Frontier10509 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10900. Scattered, with torsion in the fundamental group. -/
theorem op10900 : Curated100Frontier10900 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10904. Scattered, with nonabelian fundamental group. -/
theorem op10904 : Curated100Frontier10904 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

end

end TopologyByExample.OpenProblems.Solutions.JoinCover
