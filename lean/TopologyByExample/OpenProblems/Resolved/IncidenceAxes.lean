/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# A compact square with the axes distinguished

Keep only the nonempty product opens whose complements are covered by finitely
many coordinate lines, together with the empty set. A homeomorphism must preserve
the two families of lines up to interchange, by irreducibility.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IncidenceAxes

open Spaces.Incidence FrontierMined HomeoGroups

private noncomputable abbrev X := ternary.X

private structure Y where
  a : X
  b : X

private def pair (p : X × X) : Y := ⟨p.1, p.2⟩

private instance : TopologicalSpace Y where
  IsOpen U := IsOpen (pair ⁻¹' U) ∧ (U.Nonempty → ∃ A : Set X, A.Finite ∧
    ∀ x y, x ∉ A → y ∉ A → Y.mk x y ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, finite_empty, by simp⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, ?_⟩
    rintro ⟨p, hp, hq⟩
    obtain ⟨A, ha, h⟩ := hu.2 ⟨p, hp⟩
    obtain ⟨B, hb, k⟩ := hv.2 ⟨p, hq⟩
    exact ⟨_, ha.union hb, fun x y hx hy ↦ ⟨h x y (fun t ↦ hx (.inl t)) (fun t ↦ hy (.inl t)),
      k x y (fun t ↦ hx (.inr t)) (fun t ↦ hy (.inr t))⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hs U h).1
    rintro ⟨p, U, hu, hp⟩
    obtain ⟨A, ha, h⟩ := (hs U hu).2 ⟨p, hp⟩
    exact ⟨A, ha, fun x y hx hy ↦ mem_sUnion_of_mem (h x y hx hy) hu⟩

private theorem op {U : Set Y} : IsOpen U ↔ IsOpen (pair ⁻¹' U) ∧
    (U.Nonempty → ∃ A : Set X, A.Finite ∧ ∀ x y, x ∉ A → y ∉ A → Y.mk x y ∈ U) := Iff.rfl

private theorem cp : Continuous pair := continuous_def.mpr fun _ h ↦ (op.mp h).1

private instance : T1Space Y where
  t1 p := by
    apply isOpen_compl_iff.mp
    refine op.mpr ⟨?_, fun _ ↦ ⟨_, finite_singleton p.a,
      fun _ _ h _ he ↦ h (congrArg Y.a (show _ = p from he))⟩⟩
    have he : pair ⁻¹' {p}ᶜ = ({(p.a, p.b)} : Set (X × X))ᶜ := by
      ext q
      cases p
      simp [pair, Prod.ext_iff]
    rw [he]
    exact isOpen_compl_singleton

private noncomputable def flip : Y ≃ₜ Y :=
  let s : Y → Y := fun p ↦ ⟨p.b, p.a⟩
  have h : Continuous s := continuous_def.mpr fun U hu ↦ op.mpr
    ⟨((op.mp hu).1.preimage continuous_swap), fun ⟨p, hp⟩ ↦ by
      obtain ⟨A, ha, h⟩ := (op.mp hu).2 ⟨s p, hp⟩
      exact ⟨A, ha, fun x y hx hy ↦ h y x hy hx⟩⟩
  ⟨⟨s, s, fun _ ↦ rfl, fun _ ↦ rfl⟩, h, h⟩

private theorem coord (f g : X ≃ₜ X) :
    Continuous (fun p : Y ↦ Y.mk (f p.a) (g p.b)) := by
  refine continuous_def.mpr fun U hu ↦ op.mpr ⟨(op.mp hu).1.preimage
    (f.prodCongr g).continuous, ?_⟩
  rintro ⟨p, hp⟩
  obtain ⟨A, ha, h⟩ := (op.mp hu).2 ⟨_, hp⟩
  exact ⟨_, (ha.preimage f.injective.injOn).union (ha.preimage g.injective.injOn),
    fun x y hx hy ↦ h _ _ (fun t ↦ hx (.inl t)) (fun t ↦ hy (.inr t))⟩

private noncomputable def act (f g : X ≃ₜ X) : Y ≃ₜ Y where
  toFun p := ⟨f p.a, g p.b⟩
  invFun p := ⟨f.symm p.a, g.symm p.b⟩
  left_inv p := by simp
  right_inv p := by simp
  continuous_toFun := coord f g
  continuous_invFun := coord f.symm g.symm

private def row (a x : X) : Y := ⟨x, a⟩

private theorem er (a : X) : IsEmbedding (row a) := by
  have hc : Continuous (row a) := cp.comp (continuous_id.prodMk continuous_const)
  refine ⟨⟨?_⟩, fun _ _ h ↦ congrArg Y.a h⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hu
    let V := {p : Y | p.b ≠ a ∨ p.a ∈ U}
    refine ⟨V, op.mpr ⟨(isOpen_compl_singleton.preimage continuous_snd).union
      (hu.preimage continuous_fst), fun _ ↦ ⟨_, finite_singleton a,
        fun _ _ _ hy ↦ Or.inl hy⟩⟩, ?_⟩
    ext x
    simp [V, row]
  · rintro ⟨V, hv, rfl⟩
    exact hv.preimage hc

private theorem cl (A : Set X) (ha : A.Finite) : IsClosed {p : Y | p.b ∈ A} := by
  exact isOpen_compl_iff.mp (op.mpr ⟨ha.isClosed.isOpen_compl.preimage continuous_snd,
    fun _ ↦ ⟨A, ha, fun _ _ _ hy ↦ hy⟩⟩)

private instance : PreirreducibleSpace X := hyperconnected ternary.labels ternary.fc

private theorem same (h : Y ≃ₜ Y) (a : X) :
    (∀ x y, (h (row a x)).a = (h (row a y)).a) ∨
    (∀ x y, (h (row a x)).b = (h (row a y)).b) := by
  let S := range (h ∘ row a)
  have hs : IsPreirreducible S := by
    rw [show S = range (h ∘ row a) from rfl, ← image_univ]
    exact PreirreducibleSpace.isPreirreducible_univ.image _
      (h.continuous.comp (er a).continuous).continuousOn
  have hc : IsClosed S := by
    have he : range (row a) = {p : Y | p.b ∈ ({a} : Set X)} := by
      ext p
      exact ⟨by rintro ⟨x, rfl⟩; rfl, fun e ↦ ⟨p.a, by cases p; simp_all [row]⟩⟩
    rw [show S = _ from range_comp h (row a), he]
    exact h.isClosedMap _ (cl _ (finite_singleton _))
  obtain ⟨b, hb⟩ := exists_ne a
  have hn : Sᶜ.Nonempty := ⟨h ⟨a,b⟩, by
    rintro ⟨x, hx⟩
    exact hb (congrArg Y.b (h.injective hx)).symm⟩
  obtain ⟨A, ha, hA⟩ := (op.mp hc.isOpen_compl).2 hn
  have aux (g : Y → X) (hg : ∀ B : Set X, B.Finite → IsClosed {p : Y | g p ∈ B})
      (hh : S ⊆ {p | g p ∈ A}) : ∀ x y, g (h (row a x)) = g (h (row a y)) := by
    intro x y
    let t := g (h (row a x))
    rcases isPreirreducible_iff_isClosed_union_isClosed.mp hs _ _
      (hg {t} (finite_singleton _)) (hg (A \ {t}) ha.sdiff)
      (fun p hp ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨hh hp, h⟩) with hl | hr
    · exact (show g (h (row a y)) = t from hl (mem_range_self y)).symm
    · exact ((hr (mem_range_self x)).2 rfl).elim
  have hcl (B : Set X) (hb : B.Finite) : IsClosed {p : Y | p.a ∈ B} :=
    (cl B hb).preimage flip.continuous
  have hsub : S ⊆ {p : Y | p.a ∈ A} ∪ {p : Y | p.b ∈ A} := by
    intro p hp
    exact or_iff_not_imp_left.mpr fun hn ↦ by_contra fun hm ↦ hA _ _ hn hm hp
  exact (isPreirreducible_iff_isClosed_union_isClosed.mp hs _ _ (hcl A ha) (cl A ha)
    hsub).imp (aux Y.a hcl) (aux Y.b cl)

private theorem adjacent (h : Y ≃ₜ Y) (x y : Y) (he : x.a = y.a ∨ x.b = y.b) :
    (h x).a = (h y).a ∨ (h x).b = (h y).b := by
  obtain ⟨a, b⟩ := x
  obtain ⟨c, d⟩ := y
  change a = c ∨ b = d at he
  rcases he with rfl | rfl
  · exact (same (flip.trans h) a).imp (fun k ↦ k b d) (fun k ↦ k b d)
  · exact (same h b).imp (fun k ↦ k a c) (fun k ↦ k a c)

private def rows (h : Y ≃ₜ Y) (a : X) : Prop :=
  ∀ x y, (h ⟨x,a⟩).b = (h ⟨y,a⟩).b

private def cols (h : Y ≃ₜ Y) (a : X) : Prop :=
  ∀ x y, (h ⟨a,x⟩).a = (h ⟨a,y⟩).a

private theorem rotate (h : Y ≃ₜ Y) (b : X) (hr : rows h b) : ∀ a, cols h a := by
  intro a
  rcases same (flip.trans h) a with hc | hc
  · exact hc
  obtain ⟨c, hc'⟩ := exists_ne a
  obtain ⟨d, hd⟩ := exists_ne b
  have he : (h ⟨c,b⟩).b = (h ⟨a,d⟩).b := (hr c a).trans (hc b d)
  have := adjacent h.symm (h ⟨c,b⟩) (h ⟨a,d⟩) (.inr he)
  rw [h.symm_apply_apply, h.symm_apply_apply] at this
  exact (this.elim hc' hd.symm).elim

private noncomputable def o : X := ⟨1⟩

private theorem acts (h : Y ≃ₜ Y) (hr : rows h o) : ∃ f g, h = act f g := by
  have hc := rotate h o hr
  have hv : ∀ b, rows h b := rotate ((flip.trans h).trans flip) o (hc o)
  let f (x : X) := (h ⟨x,o⟩).a
  let g (y : X) := (h ⟨o,y⟩).b
  have he (x y : X) : h ⟨x,y⟩ = ⟨f x, g y⟩ := by
    exact congrArg₂ Y.mk (hc x y o) (hv y x o)
  have fi : Injective f := by
    intro x y hxy
    have heq : h ⟨x,o⟩ = h ⟨y,o⟩ := by rw [he, he, hxy]
    exact congrArg Y.a (h.injective heq)
  have gi : Injective g := by
    intro x y hxy
    have heq : h ⟨o,x⟩ = h ⟨o,y⟩ := by rw [he, he, hxy]
    exact congrArg Y.b (h.injective heq)
  have hi (x y : X) : f (h.symm ⟨x,y⟩).a = x ∧ g (h.symm ⟨x,y⟩).b = y := by
    have hq := (he (h.symm ⟨x,y⟩).a (h.symm ⟨x,y⟩).b).symm.trans (h.apply_symm_apply _)
    exact ⟨congrArg Y.a hq, congrArg Y.b hq⟩
  let u (x : X) := (h.symm ⟨x,g o⟩).a
  let v (y : X) := (h.symm ⟨f o,y⟩).b
  have hf : Continuous f := by
    apply (er (g o)).isInducing.continuous_iff.mpr
    exact (h.continuous.comp (er o).continuous).congr fun x ↦ he x o
  have hg : Continuous g := by
    apply ((flip.isEmbedding.comp (er (f o))).isInducing.continuous_iff).mpr
    exact (h.continuous.comp (flip.continuous.comp (er o).continuous)).congr fun y ↦ he o y
  have hu : Continuous u := by
    apply (er o).isInducing.continuous_iff.mpr
    refine (h.symm.continuous.comp (er (g o)).continuous).congr fun x ↦ ?_
    exact congrArg₂ Y.mk rfl (gi (hi x (g o)).2)
  have hw : Continuous v := by
    apply (flip.isEmbedding.comp (er o)).isInducing.continuous_iff.mpr
    refine (h.symm.continuous.comp (flip.continuous.comp (er (f o)).continuous)).congr fun y ↦ ?_
    exact congrArg₂ Y.mk (fi (hi (f o) y).1) rfl
  refine ⟨⟨⟨f, u, fun x ↦ fi (hi (f x) (g o)).1, fun x ↦ (hi x (g o)).1⟩, hf, hu⟩,
    ⟨⟨g, v, fun y ↦ gi (hi (f o) (g y)).2, fun y ↦ (hi (f o) y).2⟩, hg, hw⟩,
    Homeomorph.ext fun p ↦ he p.a p.b⟩

private theorem classify (h : Y ≃ₜ Y) : ∃ f g, h = act f g ∨ h = (act f g).trans flip := by
  rcases same h o with hs | hs
  · obtain ⟨f, g, he⟩ := acts (h.trans flip) hs
    exact ⟨f, g, .inr (by rw [← he]; rfl)⟩
  obtain ⟨f, g, he⟩ := acts h hs
  exact ⟨f, g, .inl he⟩

private theorem even (h : Y ≃ₜ Y) : ∃ f g, ∀ p, h (h p) = act f g p := by
  obtain ⟨f, g, rfl | rfl⟩ := classify h
  · exact ⟨f.trans f, g.trans g, fun _ ↦ rfl⟩
  · exact ⟨f.trans g, g.trans f, fun _ ↦ rfl⟩

private theorem periodicY : TorsionHomeomorphismGroup Y := by
  have tx : TorsionHomeomorphismGroup X := torsion ternary.sharp ternary_torsion
  constructor
  intro h
  obtain ⟨f, g, he⟩ := even h
  obtain ⟨m, hm, hf⟩ := tx.out f
  obtain ⟨n, hn, hg⟩ := tx.out g
  have hi (k : ℕ) (p : Y) : (h^[2])^[k] p = ⟨f^[k] p.a, g^[k] p.b⟩ := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply' f, iterate_succ_apply' g]
      exact he ⟨f^[k] p.a, g^[k] p.b⟩
  refine ⟨2 * (m * n), by positivity, funext fun p ↦ ?_⟩
  rw [iterate_mul, hi, iterate_mul f, hf, iterate_id, Nat.mul_comm, iterate_mul g, hg, iterate_id]
  rfl

private theorem cnt : CountableHomeomorphismGroup Y := by
  have : Countable (X ≃ₜ X) := Injective.countable (f := fun g : X ≃ₜ X ↦ g o)
    fun f g he ↦ ((unique ternary.sharp).out o (g o)).unique he rfl
  let rep (p : Bool × (X ≃ₜ X) × (X ≃ₜ X)) :=
    if p.1 then act p.2.1 p.2.2 else (act p.2.1 p.2.2).trans flip
  have hs : Surjective rep := by
    intro h
    obtain ⟨f, g, rfl | rfl⟩ := classify h
    · exact ⟨(true, f, g), rfl⟩
    · exact ⟨(false, f, g), rfl⟩
  exact ⟨hs.countable⟩

private theorem no_swap : ¬ BihomogeneousSpace Y := by
  intro hh
  apply ternary.nonbool ternary_nonbool
  constructor
  intro x y
  obtain ⟨h, hx, hy⟩ := hh.out ⟨x,x⟩ ⟨y,y⟩
  obtain ⟨f, g, rfl | rfl⟩ := classify h
  · exact ⟨f, congrArg Y.a hx, congrArg Y.a hy⟩
  · exact ⟨g, congrArg Y.a hx, congrArg Y.a hy⟩

private theorem no_unique : ¬ UniquelyHomogeneousSpace Y := by
  intro hh
  have he : flip = Homeomorph.refl Y := (hh.out ⟨o,o⟩ ⟨o,o⟩).unique rfl rfl
  obtain ⟨p, hp⟩ := exists_ne o
  exact hp (congrArg Y.a (DFunLike.congr_fun he (⟨o,p⟩ : Y)))

private instance : HomogeneousSpace Y where
  out p q := by
    obtain ⟨f, hf⟩ := (homogeneous (S := ternary.S)).out p.a q.a
    obtain ⟨g, hg⟩ := (homogeneous (S := ternary.S)).out p.b q.b
    exact ⟨act f g, congrArg₂ Y.mk hf hg⟩

private theorem onto : Surjective pair := fun p ↦ ⟨(p.a,p.b), rfl⟩

private instance : CompactSpace Y := by
  have : NoetherianSpace X := noetherian
  have : CompactSpace X := isCompact_univ_iff.mp (noetherianSpace_iff_isCompact.mp this _)
  exact onto.compactSpace cp

private instance : PreconnectedSpace Y := by
  have : PreconnectedSpace X := by
    constructor
    intro U V hu hv _ hx hy
    exact PreirreducibleSpace.isPreirreducible_univ U V hu hv hx hy
  constructor
  rw [← onto.range_eq]
  exact isPreconnected_range cp

/-- A compact connected transitive space with periodic motions and a nontrivial
point stabilizer. -/
public theorem op11503 : HomeomorphismObstructionRowMUA11503 :=
  ⟨Y, inferInstance, inferInstance, periodicY, no_unique, homogeneous_openOrbits,
    inferInstance, inferInstance⟩

/-- The same action is countable and cannot interchange every pair. -/
public theorem op11557 : HomeomorphismObstructionRowMUA11557 :=
  ⟨Y, inferInstance, inferInstance, cnt, no_swap, no_unique, homogeneous_openOrbits,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.IncidenceAxes
