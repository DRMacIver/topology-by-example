/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.UrysohnsLemma

/-!
# Homotopy uniqueness for compact quotients of contractible covers

For a regular covering with contractible total space and compact Hausdorff base,
the deck group determines the homotopy type of the base. To build a map upstairs
we construct a family of contractions on the target, parametrised by the source
and equivariant under simultaneous translation. Each step contracts in the
coordinates of a single sheet, with a cutoff supported in a trivialising open set.
Compactness lets us compose finitely many steps so the final value is independent
of the starting point. This yields both existence and homotopy uniqueness of
equivariant maps, without choosing cell structures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Function
open scoped unitInterval

namespace TopologyByExample.CWComplexes

namespace CoverComparison

variable {X Y E F G H : Type*} [TopologicalSpace E] [TopologicalSpace F]
    [TopologicalSpace X] [TopologicalSpace Y] [Group G] [Group H]
    [MulAction G E] [MulAction H F] {p : E → X} {q : F → Y}

private lemma coords (hp : IsQuotientCoveringMap p G) (x : X) :
    ∃ (V : Set X) (c : E → G), IsOpen V ∧ x ∈ V ∧
      (∀ e, p e ∈ V → ∀ᶠ d in 𝓝 e, c d = c e) ∧
      ∀ e, p e ∈ V → ∀ g : G, c (g • e) = g * c e := by
  classical
  have := hp.toContinuousConstSMul
  obtain ⟨a, rfl⟩ := hp.surjective x
  obtain ⟨D, ha, hd⟩ := hp.disjoint a
  let U := interior D
  have ho : IsOpen U := isOpen_interior
  have hex (e : E) (h : p e ∈ p '' U) : ∃ g : G, g⁻¹ • e ∈ U := by
    obtain ⟨d, hd, he⟩ := h
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp he.symm
    change g • d = e at hg
    exact ⟨g, by rw [← hg, inv_smul_smul]; exact hd⟩
  let c : E → G := fun e ↦ if h : p e ∈ p '' U then (hex e h).choose else 1
  have hmem (e : E) (h : p e ∈ p '' U) : (c e)⁻¹ • e ∈ U := by
    unfold c
    rw [dite_eq_left h]
    exact (hex e h).choose_spec
  have huniq (d : E) (g : G) (hdg : g⁻¹ • d ∈ U) : c d = g := by
    have h := hmem d ⟨_, hdg, hp.map_smul _⟩
    have hh := hd ((c d)⁻¹ * g)
      ⟨_, ⟨_, interior_subset hdg, mul_smul _ _ _ |>.trans
        (congrArg ((c d)⁻¹ • ·) (smul_inv_smul g d))⟩, interior_subset h⟩
    exact inv_mul_eq_one.mp hh
  refine ⟨p '' U, c, hp.isCoveringMap.isOpenMap _ ho, ⟨a, mem_interior_iff_mem_nhds.mpr ha, rfl⟩,
    ?_, ?_⟩
  · intro e he
    filter_upwards [(ho.preimage (continuous_const_smul (c e)⁻¹)).mem_nhds (hmem e he)]
      with d hd'
    exact huniq d _ hd'
  · intro e he g
    apply huniq
    rw [mul_inv_rev, mul_smul, inv_smul_smul]
    exact hmem e he

private def Collapses (p : E → X) (φ : G →* H) (F : Type*) [TopologicalSpace F]
    [MulAction H F] (s : Set X) : Prop :=
  ∃ L : C(I × E × F, F), (∀ e z, L (0, e, z) = z) ∧
    (∀ t e z (g : G), L (t, g • e, φ g • z) = φ g • L (t, e, z)) ∧
    ∀ e, p e ∈ s → ∀ z w, L (1, e, z) = L (1, e, w)

omit [TopologicalSpace X] in
private lemma collapse_union {φ : G →* H} {s t : Set X} (hs : Collapses p φ F s)
    (ht : Collapses p φ F t) : Collapses p φ F (s ∪ t) := by
  obtain ⟨L, l₀, leq, l₁⟩ := hs
  obtain ⟨M, m₀, meq, m₁⟩ := ht
  refine ⟨⟨fun u ↦ M (u.1, u.2.1, L u),
    M.continuous.comp (continuous_fst.prodMk
      ((continuous_fst.comp continuous_snd).prodMk L.continuous))⟩, ?_, ?_, ?_⟩
  · intro e z
    exact (m₀ e _).trans (l₀ e z)
  · intro t e z g
    change M (t, g • e, L (t, g • e, φ g • z)) = φ g • M (t, e, L (t, e, z))
    rw [leq, meq]
  · intro e he z w
    change M (1, e, L (1, e, z)) = M (1, e, L (1, e, w))
    rcases he with he | he
    · rw [l₁ e he z w]
    · exact m₁ e he _ _

variable [CompactSpace X] [T2Space X] [ContractibleSpace F] [ContinuousConstSMul H F]

private lemma collapse_local (hp : IsQuotientCoveringMap p G) (φ : G →* H) (x : X) :
    ∃ K ∈ 𝓝 x, Collapses p φ F K := by
  obtain ⟨V, c, ho, hx, hc, heq⟩ := coords hp x
  obtain ⟨K, hk, hi, hsub⟩ := exists_compact_subset ho hx
  obtain ⟨ρ, hρ, _, hs, hb⟩ := exists_continuousMap_one_of_isCompact_subset_isOpen hk ho hsub
  let r : X → I := fun y ↦ ⟨ρ y, hb y⟩
  have hr : Continuous r := ρ.continuous.subtype_mk _
  obtain ⟨z₀, ⟨D⟩⟩ := id_nullhomotopic F
  let L : H → I × E × F → F := fun h u ↦ h • D (u.1 * r (p u.2.1), h⁻¹ • u.2.2)
  have hL (h : H) : Continuous (L h) :=
    (continuous_const_smul h).comp (D.continuous.comp
      ((continuous_fst.mul
        (hr.comp (hp.continuous.comp (continuous_fst.comp continuous_snd)))).prodMk
        ((continuous_const_smul h⁻¹).comp (continuous_snd.comp continuous_snd))))
  have hzero (h : H) (u : I × E × F) (hu : u.1 * r (p u.2.1) = 0) : L h u = u.2.2 := by
    dsimp [L]
    simp [hu]
  let M : I × E × F → F := fun u ↦ L (φ (c u.2.1)) u
  have hM : Continuous M := by
    rw [continuous_iff_continuousAt]
    intro u
    by_cases hu : p u.2.1 ∈ V
    · apply (hL (φ (c u.2.1))).continuousAt.congr_of_eventuallyEq
      filter_upwards [(continuous_fst.comp continuous_snd).continuousAt.eventually
        (hc _ hu)] with v hv
      exact congrArg (fun g ↦ L (φ g) v) hv
    · apply (continuous_snd.comp continuous_snd).continuousAt.congr_of_eventuallyEq
      have hz := notMem_tsupport_iff_eventuallyEq.mp (mt (@hs _) hu)
      filter_upwards [(hp.continuous.comp
        (continuous_fst.comp continuous_snd)).continuousAt.eventually hz] with v hv
      apply hzero
      have hv' : r (p v.2.1) = 0 := Subtype.ext hv
      rw [hv', mul_zero]
  refine ⟨K, mem_interior_iff_mem_nhds.mp hi, ⟨M, hM⟩, fun e z ↦ hzero _ _ (zero_mul _), ?_, ?_⟩
  · intro t e z g
    change M (t, g • e, φ g • z) = φ g • M (t, e, z)
    by_cases he : p e ∈ V
    · dsimp [M, L]
      rw [hp.map_smul, heq e he, map_mul, mul_inv_rev, mul_smul, mul_smul, inv_smul_smul]
    · have hz : r (p e) = 0 :=
        Subtype.ext ((notMem_tsupport_iff_eventuallyEq.mp (mt (@hs _) he)).eq_of_nhds)
      have hg : r (p (g • e)) = 0 := by rw [hp.map_smul, hz]
      exact (hzero _ (t, g • e, φ g • z) (by simp [hg])).trans
        (congrArg (φ g • ·) (hzero _ (t, e, z) (by simp [hz])).symm)
  · intro e he z w
    have h1 : r (p e) = 1 := Subtype.ext (hρ he)
    change M (1, e, z) = M (1, e, w)
    simp [M, L, h1]

private lemma collapse (hp : IsQuotientCoveringMap p G) (φ : G →* H) :
    Collapses p φ F univ := by
  classical
  choose K hk h using collapse_local (F := F) hp φ
  obtain ⟨S, hu, hs⟩ := isCompact_univ.elim_nhds_subcover K (fun x _ ↦ hk x)
  rw [← eq_univ_of_univ_subset hs]
  clear hs hu
  induction S using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    exact ⟨⟨fun u ↦ u.2.2, continuous_snd.comp continuous_snd⟩, fun _ _ ↦ rfl,
      fun _ _ _ _ ↦ rfl, fun _ h ↦ h.elim⟩
  | insert x S _ ih =>
    rw [Finset.set_biUnion_insert]
    exact collapse_union (h x) ih

private lemma equivariant (hp : IsQuotientCoveringMap p G) (φ : G →* H) :
    ∃ f : C(E, F), ∀ (g : G) e, f (g • e) = φ g • f e := by
  obtain ⟨L, _, he, h1⟩ := collapse (F := F) hp φ
  obtain ⟨z⟩ := (inferInstance : Nonempty F)
  refine ⟨⟨fun e ↦ L (1, e, z), L.continuous.comp
    (continuous_const.prodMk (continuous_id.prodMk continuous_const))⟩, ?_⟩
  intro g e
  exact (h1 _ (mem_univ _) z _).trans (he 1 e z g)

private lemma descend (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q H)
    (φ : G →* H) :
    ∃ (f : C(E, F)) (b : C(X, Y)), (∀ (g : G) e, f (g • e) = φ g • f e) ∧
      ∀ e, b (p e) = q (f e) := by
  obtain ⟨f, hf⟩ := equivariant (F := F) hp φ
  let P : C(E, X) := ⟨p, hp.continuous⟩
  let R : C(E, Y) := ⟨q ∘ f, hq.continuous.comp f.continuous⟩
  have h : FactorsThrough R P := by
    intro a b hab
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp hab
    change g • b = a at hg
    subst a
    change q (f (g • b)) = q (f b)
    rw [hf, hq.map_smul]
  have hP : IsQuotientMap P := hp.toIsQuotientMap
  exact ⟨f, hP.lift R h, hf, DFunLike.congr_fun (hP.lift_comp R h)⟩

private lemma homotopic (hp : IsQuotientCoveringMap p G) [ContractibleSpace E] (f : C(E, E))
    (b : C(X, X)) (hf : ∀ (g : G) e, f (g • e) = g • f e) (hb : ∀ e, b (p e) = p (f e)) :
    b.Homotopic (ContinuousMap.id X) := by
  have := hp.toContinuousConstSMul
  obtain ⟨L, h0, he, h1⟩ := collapse (F := E) hp (MonoidHom.id G)
  let P : C(I × E, I × X) :=
    ⟨Prod.map id p, continuous_id.prodMap hp.continuous⟩
  have hP : IsQuotientMap P :=
    (IsOpenQuotientMap.id.prodMap hp.isOpenQuotientMap).isQuotientMap
  have aux (f : C(E, E)) (b : C(X, X)) (hf : ∀ (g : G) e, f (g • e) = g • f e)
      (hb : ∀ e, b (p e) = p (f e)) :
      ∃ c : C(X, X), b.Homotopic c ∧ ∀ e, c (p e) = p (L (1, e, e)) := by
    let R : C(I × E, X) :=
      ⟨fun u ↦ p (L (u.1, u.2, f u.2)), hp.continuous.comp (L.continuous.comp
        (continuous_fst.prodMk (continuous_snd.prodMk (f.continuous.comp continuous_snd))))⟩
    have h : FactorsThrough R P := by
      rintro ⟨t, a⟩ ⟨s, d⟩ h
      change (t, p a) = (s, p d) at h
      obtain ⟨rfl, had⟩ := Prod.mk.inj h
      obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp had
      change g • d = a at hg
      subst a
      change p (L (t, g • d, f (g • d))) = p (L (t, d, f d))
      rw [hf]
      exact (congrArg p (he t d (f d) g)).trans (hp.map_smul _)
    let D := hP.lift R h
    have hd (t : I) (e : E) : D (t, p e) = p (L (t, e, f e)) :=
      DFunLike.congr_fun (hP.lift_comp R h) (t, e)
    refine ⟨⟨fun x ↦ D (1, x), D.continuous.comp (continuous_const.prodMk continuous_id)⟩,
      ⟨{ toContinuousMap := D, map_zero_left := ?_, map_one_left := fun _ ↦ rfl }⟩,
      fun e ↦ (hd 1 e).trans (congrArg p (h1 e (mem_univ _) _ _))⟩
    intro x
    obtain ⟨e, rfl⟩ := hp.surjective x
    exact (hd 0 e).trans ((congrArg p (h0 e (f e))).trans (hb e).symm)
  obtain ⟨c, hc, hc'⟩ := aux f b hf hb
  obtain ⟨d, hd, hd'⟩ :=
    aux (ContinuousMap.id E) (ContinuousMap.id X) (fun _ _ ↦ rfl) (fun _ ↦ rfl)
  have hcd : c = d := ContinuousMap.ext fun x ↦ by
    obtain ⟨e, rfl⟩ := hp.surjective x
    exact (hc' e).trans (hd' e).symm
  exact hc.trans (hcd.symm ▸ hd.symm)

end CoverComparison

open CoverComparison

/-- Compact Hausdorff quotients of contractible regular covers are homotopy equivalent
when the groups acting on the covers are isomorphic. -/
theorem homotopyEquiv_of_regularCovers {X Y E F G H : Type*} [TopologicalSpace E]
    [TopologicalSpace F] [TopologicalSpace X] [TopologicalSpace Y] [Group G] [Group H]
    [MulAction G E] [MulAction H F] [CompactSpace X] [T2Space X] [CompactSpace Y]
    [T2Space Y] [ContractibleSpace E] [ContractibleSpace F] {p : E → X} {q : F → Y}
    (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q H) (φ : G ≃* H) :
    Nonempty (ContinuousMap.HomotopyEquiv X Y) := by
  have := hp.toContinuousConstSMul
  have := hq.toContinuousConstSMul
  obtain ⟨f, b, hf, hb⟩ := descend hp hq φ.toMonoidHom
  obtain ⟨g, c, hg, hc⟩ := descend hq hp φ.symm.toMonoidHom
  refine ⟨⟨b, c, homotopic hp (g.comp f) _ ?_ ?_, homotopic hq (f.comp g) _ ?_ ?_⟩⟩
  · intro a e
    simp [hf, hg]
  · intro e
    simp [hb, hc]
  · intro a z
    simp [hg, hf]
  · intro z
    simp [hc, hb]

end TopologyByExample.CWComplexes
