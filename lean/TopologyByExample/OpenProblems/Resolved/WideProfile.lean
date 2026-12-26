/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionCoarse
public import TopologyByExample.OpenProblems.Resolved.MotionProfile
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Nonseparable realizations

Suppose each countable set is fixed pointwise by a nonidentity element.
The contact property ensures the fixed set has empty interior, so every
countable set is nowhere dense. This remains true after passing to the
hyperconnected coarsening, whose filter contains all dense opens.

The catalogue's countable dense homogeneity condition therefore holds
vacuously. Nonseparability is required for these periodic profiles.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

variable {G X : Type} [Group G] [MulAction G X]

section

variable [t : TopologicalSpace X]

/-- No injective parametrization of this set is Urysohn in the induced topology. -/
@[expose] public def BadChart (D : Set X) : Prop :=
  ∀ (Y : Type) [Nontrivial Y] (f : Y → X), Function.Injective f → range f = D →
    ¬ @T25Space Y (TopologicalSpace.induced f t)

private theorem bad_chart {D : Set X} (ho : IsOpen D) (hd : Contact X D) : BadChart D := by
  rintro Y _ f hf rfl h
  let := TopologicalSpace.induced f t
  have he : IsEmbedding f := ⟨⟨rfl⟩, hf⟩
  have op := he.isInducing.isOpenMap ho
  obtain ⟨x, y, hn⟩ := exists_pair_ne Y
  obtain ⟨U, hx, hu, V, hy, hv, hs⟩ := exists_open_nhds_disjoint_closure hn
  obtain ⟨_, ⟨z, rfl⟩, hz, hz'⟩ :=
    (hd _ _ (op U hu) (op V hv) ((show U.Nonempty from ⟨x, hx⟩).image f)
      ((show V.Nonempty from ⟨y, hy⟩).image f)).nonempty
  refine Set.disjoint_left.mp hs (show z ∈ closure U from ?_) ?_
  · rw [he.closure_eq_preimage_closure_image]
    exact hz
  · rw [he.closure_eq_preimage_closure_image]
    exact hz'

private theorem t25_mono {Y : Type} {a b : TopologicalSpace Y} (hab : a ≤ b)
    (h : @T25Space Y b) : @T25Space Y a :=
  @T25Space.of_injective_continuous Y Y a b h id Function.injective_id (continuous_id_of_le hab)

private theorem bad_mono {D : Set X} (h : BadChart D) {u : TopologicalSpace X} (hu : t ≤ u) :
    @BadChart X u D :=
  fun Y _ f hf he h' ↦ h Y f hf he (t25_mono (induced_mono hu) h')

private theorem not_t25 [Nontrivial X] (h : Contact X univ) : ¬ T25Space X := by
  intro ht
  obtain ⟨x, y, hn⟩ := exists_pair_ne X
  obtain ⟨U, hx, hu, V, hy, hv, hs⟩ := exists_open_nhds_disjoint_closure hn
  obtain ⟨_, _, ha, hb⟩ := (h _ _ hu hv ⟨x, hx⟩ ⟨y, hy⟩).nonempty
  exact Set.disjoint_left.mp hs ha hb

variable [T2Space X] (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (hm : ∀ g : G, g ≠ 1 → Contact X {x | g • x ≠ x})

include hc hm in
private theorem moved_dense {g : G} (hg : g ≠ 1) : Dense {x : X | g • x ≠ x} := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  by_contra hh
  have hf : U ⊆ {a | g • a = a} := fun x hx ↦ by_contra fun h ↦ hh ⟨x, hx, h⟩
  obtain ⟨x, hx, hx', _⟩ := (hm g hg _ _ hu hu hn hn).nonempty
  exact hx (closure_minimal hf (isClosed_eq (hc g) continuous_id) hx')

include hc hm in
private theorem realize [Infinite X] [PreconnectedSpace X] {c : X → Color} (r : Rich G c univ)
    (sep : Separates G c) (ht : t ≤ coarse G c)
    (he : ∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x)
    (hd : Contact X univ) (hu : IsOpen {x | (c x).2 ≠ 2})
    (hf : ∀ K : Set X, IsCompact K → K.Finite)
    (fixed : ∀ A : Set X, A.Countable → ∃ g : G, g ≠ 1 ∧ ∀ x ∈ A, g • x = x)
    (b : Bool) :
    ∃ (_ : TopologicalSpace X), T1Space X ∧ (if b then T2Space X else ¬ T2Space X) ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      (∀ K : Set X, IsCompact K → K.Finite) ∧ ¬ T25Space X ∧
      (∀ g : G, g ≠ 1 → BadChart {x : X | g • x ≠ x}) ∧
      ¬ StronglyLocallyHomogeneousSpace X ∧
      (∀ A : Set X, A.Countable → ¬ Dense A) ∧ PreconnectedSpace X := by
  obtain ⟨p, hp, sh, den, hs, _⟩ := motion_filter r sep ht hc hu
  obtain ⟨z⟩ := (inferInstance : Nonempty X)
  obtain ⟨V, W, hv, hz, hw, hw', hvw⟩ := sh z
  have choose : ∃ u : TopologicalSpace X, t ≤ u ∧ @T1Space X u ∧
      (if b then @T2Space X u else ¬ @T2Space X u) ∧
      (∀ g : G, @Continuous X X u u (fun x ↦ g • x)) ∧
      (∀ e : @Homeomorph X X u u, ∃ g : G, ∀ x, e x = g • x) ∧
      (∀ K : Set X, @IsCompact X u K → K.Finite) ∧ @IsOpen X u W ∧
      (∀ U : Set X, @IsOpen X t U → @Dense X t U → @IsOpen X u U) := by
    cases b with
    | true => exact ⟨t, le_rfl, inferInstance, inferInstanceAs (T2Space X), hc, he, hf, hw,
        fun _ h _ ↦ h⟩
    | false =>
      refine ⟨trim p, fun _ h ↦ ((open_trim p).mp h).1, trim_t1 den, trim_not_t2 p, hs, ?_,
        fun _ h ↦ trim_finite sh den hf h, (open_trim p).mpr ⟨hw, fun _ ↦ hw'⟩,
        fun U h d ↦ (open_trim p).mpr ⟨h, fun _ ↦ den U h d⟩⟩
      intro e
      obtain ⟨f, h⟩ := lift_trim sh e
      obtain ⟨g, hg⟩ := he f
      exact ⟨g, fun x ↦ (h x).trans (hg x)⟩
  obtain ⟨u, le, one, two, act, all, fin, op, keep⟩ := choose
  let := t
  refine ⟨u, one, two, act, all, fin, fun h ↦ not_t25 hd (t25_mono le h),
    fun g h ↦ bad_mono (bad_chart (isOpen_ne_fun (hc g) continuous_id) (hm g h)) le,
    ?_, ?_, @PreconnectedSpace.mk X u fun U B hu hb ↦
      @isPreconnected_univ X t _ U B (le _ hu) (le _ hb)⟩
  · intro h
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hw'
    obtain ⟨U, hU, hx', hW, htr⟩ := @StronglyLocallyHomogeneousSpace.out X u h x W op hx
    obtain ⟨y, hy, hn⟩ :=
      (large_open (le _ hU) ⟨x, hx'⟩).exists_notMem_finite (finite_singleton x)
    obtain ⟨e, hey, hfix⟩ := htr x hx' y hy
    obtain ⟨g, hg⟩ := all e
    have hn' : g ≠ 1 := by
      rintro rfl
      exact hn (hey.symm.trans ((hg x).trans (one_smul _ _)))
    obtain ⟨a, ha, ha'⟩ := (moved_dense hc hm hn').inter_open_nonempty _ hv ⟨z, hz⟩
    exact ha' ((hg a).symm.trans (hfix a fun h ↦ Set.disjoint_left.mp hvw ha (hW h)))
  intro A ha h
  obtain ⟨g, hg, fixedA⟩ := fixed A ha
  have d := moved_dense hc hm hg
  have hm' := keep _ (isOpen_ne_fun (hc g) continuous_id) d
  obtain ⟨x, hx⟩ := d.nonempty
  obtain ⟨y, hy, hy'⟩ := (@mem_closure_iff X u x A).mp (h x) _ hm' hx
  exact hy (fixedA y hy')

end

private def homeo [TopologicalSpace X] (hc : ∀ g : G, Continuous (fun x : X ↦ g • x))
    (g : G) : X ≃ₜ X where
  toFun := fun x ↦ g • x
  invFun := fun x ↦ g⁻¹ • x
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := hc g
  continuous_invFun := hc _

/-- A choice of Hausdorff or hyperconnected topology on a nonseparable action. -/
public theorem profiles [Infinite X] (b : Bool) {c : X → Color} (r : Rich G c univ)
    (two : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)
    (fixed : ∀ A : Set X, A.Countable → ∃ g : G, g ≠ 1 ∧ ∀ x ∈ A, g • x = x)
    (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    ∃ (_ : TopologicalSpace X), T1Space X ∧ (if b then T2Space X else ¬ T2Space X) ∧
      PreconnectedSpace X ∧ StronglyTwoHomogeneousSpace X ∧ TorsionHomeomorphismGroup X ∧
      ¬ CompactSpace X ∧ ¬ TopologicalSpace.MetrizableSpace X ∧
      ¬ CountableHomeomorphismGroup X ∧ ¬ StronglyLocallyHomogeneousSpace X ∧
      CountableDenseHomogeneousSpace X ∧ ¬ AdmitsTopologicalGroupStructure X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      (∀ K : Set X, IsCompact K → K.Finite) ∧ ¬ T25Space X ∧
      (∀ g : G, g ≠ 1 → BadChart {x : X | g • x ≠ x}) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have trans := of_two two
  have sep := separates two r
  obtain ⟨t, fine, ht, hconn, hc, he, hm, hd, _, hu, hf⟩ :=
    decorated_coarse r sep trans x ∅ (by simp) (by simp)
  obtain ⟨u, h1, h2, act, all, fin, nt, chart, ns, nd, conn⟩ :=
    realize hc hm r sep fine he hd hu (hf rfl) fixed b
  refine ⟨u, h1, h2, conn, @StronglyTwoHomogeneousSpace.mk X u ?_,
    @TorsionHomeomorphismGroup.mk X u ?_, ?_, ?_, ?_, ns,
    @CountableDenseHomogeneousSpace.mk X u ?_, ?_, act, all, fin, nt, chart⟩
  · intro a b c d hab hcd
    obtain ⟨g, ha, hb⟩ := two _ _ _ _ hab hcd
    exact ⟨homeo act g, ha, hb⟩
  · intro e
    obtain ⟨g, hg⟩ := all e
    obtain ⟨n, hn, h⟩ := per g
    refine ⟨n, hn, ?_⟩
    rw [show (e : X → X) = (g • ·) from funext hg, smul_iterate, h, one_smul_eq_id]
  · intro h
    exact infinite_univ (fin _ (@isCompact_univ X u h))
  · intro h
    exact nt (by let := u; infer_instance)
  · intro h
    let := u
    have := h.out
    have onto : Function.Surjective (fun e : X ≃ₜ X ↦ e x) := by
      intro y
      obtain ⟨g, hg⟩ := trans x y
      exact ⟨homeo act g, hg⟩
    have : Countable X := onto.countable
    exact nd univ countable_univ dense_univ
  · exact fun A _ ha hd _ _ ↦ (nd A ha hd).elim
  · intro h
    let := u
    obtain ⟨grp, top⟩ := h.out
    let : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
    exact nt inferInstance

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
