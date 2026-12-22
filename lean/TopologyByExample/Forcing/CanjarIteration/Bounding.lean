/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Book
public import TopologyByExample.Forcing.HechlerIteration.Cond
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Preservation of an unbounded family

An increasing unbounded family of length `ω₁` in the ground model remains unbounded in every
finite support iteration of the stages. The successor step uses the promise made by the stage. At
a limit stage a name has countable support, and each index in the support gives an approximation
to the named relation at an earlier stage. One member of the family then works for the ground
model and for all these approximations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The family increases modulo finite sets. -/
@[expose] def Increasing (O B : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
    ∀ v, ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ZFSet.pair η (ZFSet.pair n v) ∈ B

/-- The member `ξ` of the family is hit infinitely often by a relation. -/
private def Hits (B ξ : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
    P n v ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B

private theorem Hits.mono {B ξ : ZFSet.{u}} {P Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Hits B ξ P) (hPQ : ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, P n v → Q n v) :
    Hits B ξ Q := fun m hm ↦
  let ⟨n, hn, hmn, v, hv, hP, hB⟩ := h m hm
  ⟨n, hn, hmn, v, hv, hPQ n hn v hv hP, hB⟩

private theorem Hits.up {O B ξ η : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hB : Increasing O B) (hξ : ξ ∈ O) (hη : η ∈ O) (hlt : ξ ∈ η) (h : Hits B ξ P) :
    Hits B η P := by
  intro m hm
  obtain ⟨k, hk, hkB⟩ := hB ξ hξ η hη hlt
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, hn, hmn, v, hv, hP, h⟩ := h _ (zfNat_mem_omega (max a b))
  exact ⟨n, hn, fun x hx ↦ hmn (zfNat_subset_iff.mpr (le_max_left a b) hx), v, hv, hP,
    hkB n hn (fun x hx ↦ hmn (zfNat_subset_iff.mpr (le_max_right a b) hx)) v h⟩

private theorem pair_apply {f a b x : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) (hx : x ∈ a) :
    ZFSet.pair x (apply f x) ∈ f := by
  obtain ⟨y, hy, -⟩ := hf.2 x hx
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hy]

/-- One member of the family is hit by countably many relations. -/
private theorem exists_uniform {N : Set ZFSet.{u}} [TransitiveModel N] {B S W : ZFSet.{u}}
    (hB : B ∈ N) (hinc : Increasing (aleph1In N) B) (hS : S ∈ N) (hSc : IsCountableIn N S)
    (hW : W ∈ N) (h : ∀ γ ∈ S, ∃ ξ ∈ aleph1In N,
      Hits B ξ fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W) :
    ∃ β ∈ aleph1In N, ∀ η ∈ aleph1In N, β ⊆ η → ∀ γ ∈ S,
      Hits B η fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (I := S) (B := aleph1In N)
    (P := fun γ ξ ↦ Hits B ξ fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W) hS h1 (by
      unfold Definable2 Hits
      definable_terms) h
  have hrs : ran F ⊆ aleph1In N := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2
  obtain ⟨β, hβ, hβF⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hF) hrs
    (hasInjectionIn_trans (ran_mem hF) hS hωN (hasInjectionIn_ran_of_func hS hF hFf) hSc)
  refine ⟨β, hβ, fun η hη hle γ hγ ↦ ?_⟩
  have hv := apply_mem_codomain hFf hγ
  exact (hFs γ hγ).up hinc hv hη (hle (hβF _ (mem_ran.mpr
    ⟨γ, pair_apply hFf hγ⟩)))

section Poset

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set of pairs of a pair of natural numbers and a condition, used as a name for a relation on
the natural numbers. -/
private structure IsCode (P : ForcingPoset M) (Γ : ZFSet.{u}) : Prop where
  mem : Γ ∈ M
  sub : ∀ n v q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ →
    n ∈ ZFSet.omega.{u} ∧ v ∈ ZFSet.omega.{u} ∧ q ∈ P.P

/-- A condition that decides that no member of `Z` belongs to the named relation. -/
private theorem IsCode.exists_avoid {P : ForcingPoset M} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {Z p : ZFSet.{u}} (hZ : Z ∈ M) (hp : p ∈ G)
    (hav : ∀ n v, ZFSet.pair n v ∈ Z → ∀ q ∈ G, ZFSet.pair (ZFSet.pair n v) q ∉ Γ) :
    ∃ r ∈ G, P.Le r p ∧ ∀ n v, ZFSet.pair n v ∈ Z → ∀ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ →
      ¬ P.Compat r q := by
  have hΓ := h.mem
  have hP := P.P_mem
  have hle := P.le_mem
  let E := ZFSet.sep (fun r ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ Z ∧
    ∃ q ∈ P.P, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) P.P
  have hE : E ∈ M := by
    refine sep_mem' hP ?_
    definable_terms
  obtain ⟨r, hr, hrp, hav'⟩ := b3_exists_cond_avoiding_of_generic P hG hp hE fun r hr hrG ↦ by
    obtain ⟨hrP, n, -, v, -, hZ, q, hq, hjq, hle⟩ := ZFSet.mem_sep.mp hr
    exact hav n v hZ q (hG.upward hrG hq hle) hjq
  refine ⟨r, hr, hrp, fun n v hZ q hjq ⟨s, hs, hsr, hsq⟩ ↦ ?_⟩
  obtain ⟨hn, hv, hq⟩ := h.sub n v q hjq
  exact hav' s hs hsr (ZFSet.mem_sep.mpr ⟨hs, n, hn, v, hv, hZ, q, hq, hjq, hsq⟩)

/-- A condition that forces the named relation to be total. -/
private theorem IsCode.exists_forces_total {P : ForcingPoset M} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : ∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∃ q ∈ G,
      ZFSet.pair (ZFSet.pair n v) q ∈ Γ) :
    ∃ p ∈ G, ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ P.P, P.Le r p → ∃ v ∈ ZFSet.omega.{u},
      ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ P.Compat r q := by
  have hΓ := h.mem
  have hP := P.P_mem
  have hle := P.le_mem
  let E := ZFSet.sep (fun r ↦ ∃ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ∀ q ∈ P.P,
    ZFSet.pair (ZFSet.pair n v) q ∈ Γ →
      ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s q ∈ P.le) P.P
  have hE : E ∈ M := by
    refine sep_mem' hP ?_
    definable_terms
  obtain ⟨p, hp, -, hav⟩ := b3_exists_cond_avoiding_of_generic P hG hG.one_mem hE
    fun r hr hrG ↦ by
      obtain ⟨-, n, hn, hno⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨v, hv, q, hq, hjq⟩ := ho n hn
      obtain ⟨s, hs, hsr, hsq⟩ := hG.directed hrG hq
      exact hno v hv q (hG.subset hq) hjq ⟨s, hG.subset hs, hsr, hsq⟩
  refine ⟨p, hp, fun n hn r hr hrp ↦ ?_⟩
  by_contra hno
  refine hav r hr hrp (ZFSet.mem_sep.mpr ⟨hr, n, hn, fun v hv q hq hjq hs ↦ ?_⟩)
  exact hno ⟨v, hv, q, hjq, hs⟩

end Poset

section Iteration

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- Every relation on the natural numbers has a code with countable support. -/
private theorem exists_code {α D : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) (hD : D ∈ (M.extend _ hG).carrier) :
    ∃ Γ, IsCode (fsIterPoset M.carrier book hb hbf α hα) Γ ∧
      (∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ D ↔
        ∃ q ∈ G, ZFSet.pair (ZFSet.pair n v) q ∈ Γ) ∧
      ∃ S ∈ M.carrier, IsCountableIn M.carrier S ∧
        ∀ n v q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ → dom q ⊆ S := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωω := prod_mem hω hω
  have hP : fsDomain M.carrier α ∈ M.carrier := (fsIterPoset M.carrier book hb hbf α hα).P_mem
  obtain ⟨F, hF, hFi⟩ := isCountableIn_prod (M := M.carrier) hω hω
    (isCountableIn_omega) (isCountableIn_omega)
  have hFx : F ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hF
  let x := ZFSet.sep (fun k ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    ZFSet.pair n v ∈ D ∧ ZFSet.pair (ZFSet.pair n v) k ∈ F) ZFSet.omega
  have hx : x ∈ (M.extend _ hG).carrier := by
    refine sep_mem' omega_mem ?_
    definable_terms
  obtain ⟨Γ₀, hΓ₀, hx₀, S, hS, hSc, hΓS⟩ := Hechler.exists_code M hb hbf hα hG hx
  have hΓm := hΓ₀.mem
  let Γ := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    ∃ q ∈ fsDomain M.carrier α, z = ZFSet.pair (ZFSet.pair n v) q ∧ ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n v) k ∈ F ∧ ZFSet.pair k q ∈ Γ₀)
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) (fsDomain M.carrier α))
  have hΓM : Γ ∈ M.carrier := by
    refine sep_mem' (prod_mem hωω hP) ?_
    definable_terms
  have hΓ {n v q : ZFSet.{u}} : ZFSet.pair (ZFSet.pair n v) q ∈ Γ ↔ n ∈ ZFSet.omega.{u} ∧
      v ∈ ZFSet.omega.{u} ∧ q ∈ fsDomain M.carrier α ∧ ∃ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair n v) k ∈ F ∧ ZFSet.pair k q ∈ Γ₀ := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hn, hv, hq, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, hq⟩, n, hn, v, hv, q, hq, rfl, h⟩⟩
    rintro ⟨-, n', hn, v', hv, q', hq, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, h3⟩ := ZFSet.pair_inj.mp h1
    subst h1 h2 h3
    exact ⟨hn, hv, hq, h⟩
  refine ⟨Γ, ⟨hΓM, fun n v q h ↦ let ⟨hn, hv, hq, _⟩ := hΓ.mp h; ⟨hn, hv, hq⟩⟩,
    fun n hn v hv ↦ ?_, S, hS, hSc, fun n v q h ↦ ?_⟩
  · have hnv := ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩
    have hk := apply_mem_codomain hFi.1 hnv
    have hkF := pair_apply hFi.1 hnv
    have hkx : apply F (ZFSet.pair n v) ∈ x ↔ ZFSet.pair n v ∈ D := by
      refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨hk, n, hn, v, hv, h, hkF⟩⟩
      rintro ⟨-, n', hn', v', hv', h, h'⟩
      rwa [hFi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩) _ (ZFSet.pair_mem_prod.mpr ⟨hn', hv'⟩) _ hk
        hkF h']
    rw [← hkx, hx₀ _ hk]
    constructor
    · rintro ⟨q, hq, hkq⟩
      exact ⟨q, hq, hΓ.mpr ⟨hn, hv, hG.subset hq, _, hk, hkF, hkq⟩⟩
    · rintro ⟨q, hq, hkq⟩
      obtain ⟨-, -, -, k, -, h1, h2⟩ := hΓ.mp hkq
      exact ⟨q, hq, (isFunction_of_isFunc hFi.1).2 _ _ _ h1 hkF ▸ h2⟩
  · obtain ⟨-, -, -, k, -, -, h⟩ := hΓ.mp h
    exact hΓS k q h

/-- The relation defined by the restrictions of a code to a stage. -/
private def Row (M : Set ZFSet.{u}) [TransitiveModel M] (Γ δ : ZFSet.{u}) (G : Set ZFSet.{u})
    (n v : ZFSet.{u}) : Prop :=
  ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ restrict q δ ∈ G

private theorem tail_mem {N : Set ZFSet.{u}} [TransitiveModel N] {B ξ m : ZFSet.{u}} (hB : B ∈ N)
    (hξ : ξ ∈ N) (hm : m ∈ ZFSet.omega.{u}) : ∃ Z ∈ N, ∀ n v, ZFSet.pair n v ∈ Z ↔
      n ∈ ZFSet.omega.{u} ∧ v ∈ ZFSet.omega.{u} ∧ m ⊆ n ∧
        ZFSet.pair ξ (ZFSet.pair n v) ∈ B := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hmN := TransitiveModel.trans hω hm
  refine ⟨ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, z = ZFSet.pair n v ∧
    m ⊆ n ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) (ZFSet.prod ZFSet.omega ZFSet.omega),
    sep_mem' (prod_mem hω hω) ?_, fun n v ↦ ?_⟩
  · definable_terms
  · refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hn, hv, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, n, hn, v, hv, rfl, h⟩⟩
    rintro ⟨-, n', hn, v', hv, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    subst h1 h2
    exact ⟨hn, hv, h⟩

/-- If the member `ξ` is hit by every approximation then it is hit by the named relation. -/
private theorem limit_hit {α Γ B S ξ : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G)
    (hΓ : IsCode (fsIterPoset M.carrier book hb hbf α hα) Γ)
    (hS : ∀ n v q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ → dom q ⊆ S) (hB : B ∈ M.carrier)
    (hξ : ξ ∈ M.carrier)
    (h0 : Hits B ξ fun n v ↦ ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ)
    (h1 : ∀ γ ∈ S, γ ∈ α → Hits B ξ (Row M.carrier Γ (insert γ γ) G)) :
    Hits B ξ fun n v ↦ ∃ q ∈ G, ZFSet.pair (ZFSet.pair n v) q ∈ Γ := by
  intro m hm
  by_contra hno
  obtain ⟨Z, hZ, hZm⟩ := tail_mem hB hξ hm
  obtain ⟨p, hp, -, hav⟩ := hΓ.exists_avoid hG hZ hG.one_mem fun n v hnv q hq hjq ↦ by
    obtain ⟨hn, hv, hmn, h⟩ := (hZm n v).mp hnv
    exact hno ⟨n, hn, hmn, v, hv, ⟨q, hq, hjq⟩, h⟩
  have hpα := hG.subset hp
  have hpd := (mem_fsDomain (FSCond.stage_mem hα)).mp hpα
  have hoα := FSCond.ordinal hα
  rcases Hechler.exists_last M (S := S) hpd.2.2.2
    (fun γ hγ ↦ hoα.mem (FSCond.mem_dom_or_lt hα hpα hγ)) with h | ⟨γ, hγ, hγS, h⟩
  · obtain ⟨n, hn, hmn, v, hv, ⟨q, hjq⟩, hB'⟩ := h0 m hm
    refine hav n v ((hZm n v).mpr ⟨hn, hv, hmn, hB'⟩) q hjq ?_
    have h02 : (∅ : ZFSet.{u}) ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)
    have hr (r : ZFSet.{u}) : restrict r ∅ = ∅ :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ by
        obtain ⟨-, a, ha, -⟩ := mem_restrict.mp hz
        exact ZFSet.notMem_empty a ha
    have hP0 := (fsIterPoset M.carrier book hb hbf ∅ h02).one_mem_P
    refine FSCond.compat_of_restrict (ZFSet.empty_subset _) h02 hpα (hΓ.sub n v q hjq).2.2
      (fun γ hγ ↦ ?_) hP0 ?_ ?_
    · obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hγ
      exact (h γ h2 (hS n v q hjq h3)).elim
    · rw [hr]
      exact (fsIterPoset M.carrier book hb hbf ∅ h02).le_refl _ hP0
    · rw [hr]
      exact (fsIterPoset M.carrier book hb hbf ∅ h02).le_refl _ hP0
  · have hγα := FSCond.mem_dom_or_lt hα hpα hγ
    obtain ⟨n, hn, hmn, v, hv, ⟨q, hjq, hqG⟩, hB'⟩ := h1 γ hγS hγα m hm
    refine hav n v ((hZm n v).mpr ⟨hn, hv, hmn, hB'⟩) q hjq ?_
    have hs : insert γ γ ⊆ α := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hγα
      · exact hoα.isTransitive _ hγα hx
    have hδ := FSCond.succ_stage hα hγα
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hqG
    have hqα := (hΓ.sub n v q hjq).2.2
    have h2 := fsIter_le_restrict hα hδ hs hrp
    have h3 := fsIter_le_restrict hα hδ hs hrq
    rw [restrict_eq_self_of_mem_fsDomain (FSCond.stage_mem hδ) (restrict_mem_fsDomain
      (FSCond.stage_mem hα) (FSCond.stage_mem hδ) hs hqα)] at h3
    exact FSCond.compat_of_restrict hs hδ hpα hqα (fun x hx ↦
      h x (ZFSet.mem_inter.mp hx).1 (hS n v q hjq (ZFSet.mem_inter.mp hx).2))
      (FSCond.restrict_mem_res hG hs hδ hr).2 h2 h3

/-- The family is unbounded at a stage if it is unbounded in the ground model and at the successor
of each earlier stage. -/
private theorem limit {B α : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (h : ∀ γ ∈ α, ∀ (hγ : insert γ γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf _ hγ) K),
      Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  intro D hD htot
  obtain ⟨Γ, hΓ, hΓD, S, hS, hSc, hΓS⟩ := exists_code M hb hbf hα hG hD
  have hΓM := hΓ.mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α hα) hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP : fsDomain M.carrier α ∈ M.carrier := (fsIterPoset M.carrier book hb hbf α hα).P_mem
  have hαM := FSCond.stage_mem hα
  have hoα := FSCond.ordinal hα
  have htot' (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) : ∃ v ∈ ZFSet.omega.{u}, ∃ q ∈ G,
      ZFSet.pair (ZFSet.pair n v) q ∈ Γ :=
    let ⟨v, hv, h⟩ := htot n hn
    ⟨v, hv, (hΓD n hn v hv).mp h⟩
  -- the approximation in the ground model
  obtain ⟨ξ₀, hξ₀, hc₀⟩ := by
    let X := ZFSet.sep (fun z ↦ ∃ q ∈ fsDomain M.carrier α, ZFSet.pair z q ∈ Γ)
      (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hX : X ∈ M.carrier := by
      refine sep_mem' (prod_mem hw hw) ?_
      definable_terms
    exact h0 X hX fun n hn ↦ by
      obtain ⟨v, hv, q, hq, hjq⟩ := htot' n hn
      exact ⟨v, hv, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, q, hG.subset hq, hjq⟩⟩
  have hc₀ : Hits B ξ₀ fun n v ↦ ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ := fun m hm ↦ by
    obtain ⟨n, hn, hmn, v, hv, h, hB⟩ := hc₀ m hm
    obtain ⟨-, q, -, h⟩ := ZFSet.mem_sep.mp h
    exact ⟨n, hn, hmn, v, hv, ⟨q, h⟩, hB⟩
  have hle {γ : ZFSet.{u}} (hγ : γ ∈ α) : insert γ γ ⊆ α := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact hγ
    · exact hoα.isTransitive _ hγ hx
  -- the approximations at the successors of the members of the support
  let S' := S ∩ α
  have hS' : S' ∈ M.carrier := inter_mem hS hαM
  have hrow (γ : ZFSet.{u}) (hγ : γ ∈ S') : ∃ ξ ∈ aleph1In M.carrier,
      Hits B ξ (Row M.carrier Γ (insert γ γ) G) := by
    have hγα := (ZFSet.mem_inter.mp hγ).2
    have hδ := FSCond.succ_stage hα hγα
    have hδM := FSCond.stage_mem hδ
    have hK := fsIter_generic_restrict hb hbf hα hδ (hle hγα) hG
    let K := {p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert γ γ)}
    have hsubK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hKs : genericSet _ K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hP' := hsubK hP
    have hΓ' := hsubK hΓM
    have hδ' := hsubK hδM
    let Y := ZFSet.sep (fun z ↦ ∃ q ∈ fsDomain M.carrier α, ZFSet.pair z q ∈ Γ ∧
      restrict q (insert γ γ) ∈ genericSet (fsIterPoset M.carrier book hb hbf _ hδ) K)
        (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hY : Y ∈ (M.extend _ hK).carrier := by
      refine sep_mem' (hsubK (prod_mem hw hw)) ?_
      definable_terms
    obtain ⟨ξ, hξ, hc⟩ := h γ hγα hδ _ hK Y hY fun n hn ↦ by
      obtain ⟨v, hv, q, hq, hjq⟩ := htot' n hn
      exact ⟨v, hv, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, q, hG.subset hq, hjq,
        (mem_genericSet hK.subset).mpr (FSCond.restrict_mem_res hG (hle hγα) hδ hq)⟩⟩
    refine ⟨ξ, hξ, fun m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, v, hv, h, hB⟩ := hc m hm
    obtain ⟨-, q, -, h, hr⟩ := ZFSet.mem_sep.mp h
    exact ⟨n, hn, hmn, v, hv, ⟨q, h, ((mem_genericSet hK.subset).mp hr).1⟩, hB⟩
  have hGs : genericSet _ G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hSx := hsub hS'
  have hPx := hsub hP
  have hΓx := hsub hΓM
  have hwx := hsub hw
  let W := ZFSet.sep (fun x ↦ ∃ γ ∈ S', ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    x = ZFSet.pair γ (ZFSet.pair n v) ∧ ∃ q ∈ fsDomain M.carrier α,
      ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧
        restrict q (insert γ γ) ∈ genericSet (fsIterPoset M.carrier book hb hbf α hα) G)
    (ZFSet.prod S' (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hW : W ∈ (M.extend _ hG).carrier := by
    refine sep_mem' (prod_mem hSx (prod_mem hwx hwx)) ?_
    definable_terms
  have hWm {γ n v : ZFSet.{u}} (hγ : γ ∈ S') (hn : n ∈ ZFSet.omega.{u})
      (hv : v ∈ ZFSet.omega.{u}) : ZFSet.pair γ (ZFSet.pair n v) ∈ W ↔
        Row M.carrier Γ (insert γ γ) G n v := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, γ', -, n', -, v', -, he, q, -, hq, hr⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      subst h1 h2 h3
      exact ⟨q, hq, (mem_genericSet hG.subset).mp hr⟩
    · rintro ⟨q, hq, hr⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩⟩, γ, hγ, n, hn, v, hv,
        rfl, q, (hΓ.sub n v q hq).2.2, hq, (mem_genericSet hG.subset).mpr hr⟩
  have hSc' : IsCountableIn (M.extend _ hG).carrier S' := by
    obtain ⟨e, he, hi⟩ := isCountableIn_of_subset hS' hS (fun x hx ↦ (ZFSet.mem_inter.mp hx).1) hSc
    exact ⟨e, hsub he, hi⟩
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := exists_uniform (N := (M.extend _ hG).carrier) (hsub hB)
    (h1.symm ▸ hinc) hSx hSc' hW fun γ hγ ↦ by
      obtain ⟨ξ, hξ, h⟩ := hrow γ hγ
      exact ⟨ξ, h1.symm ▸ hξ, h.mono fun n hn v hv ↦ (hWm hγ hn hv).mpr⟩
  rw [h1] at hξ₁ hc₁
  obtain ⟨ξ, hξ, h₀ξ, h₁ξ⟩ : ∃ ξ ∈ aleph1In M.carrier, ξ₀ ∈ ξ ∧ ξ₁ ⊆ ξ := by
    obtain ⟨ζ, hζ, h2, h3⟩ := Hechler.exists_upper_index M hξ₀ hξ₁
    have hζ' : insert ζ ζ ∈ aleph1In M.carrier := Hechler.succ_mem_aleph1 hζ
    exact ⟨_, hζ', h2 hζ' (ZFSet.mem_insert _ _),
      (isOrdinal_aleph1In.mem hζ').isTransitive _ (h3 hζ' (ZFSet.mem_insert _ _))⟩
  refine ⟨ξ, hξ, (limit_hit M hb hbf hα hG hΓ hΓS hB (trans aleph1In_mem hξ)
    (hc₀.up hinc hξ₀ hξ h₀ξ) fun γ hγS hγα ↦ ?_).mono fun n hn v hv ↦ (hΓD n hn v hv).mpr⟩
  have hγ : γ ∈ S' := ZFSet.mem_inter.mpr ⟨hγS, hγα⟩
  exact (hc₁ ξ hξ h₁ξ γ hγ).mono fun n hn v hv ↦ (hWm hγ hn hv).mp

private theorem values_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {O Pc le K β Γ ξ₀ R : ZFSet.{u}} (hO : O ∈ N) (hP : Pc ∈ N) (hle : le ∈ N) (hK : K ∈ N)
    (hβ : β ∈ N) (hΓ : Γ ∈ N) (hξ : ξ₀ ∈ N) (hR : R ∈ N) :
    ZFSet.sep (fun x ↦ ∃ ξ ∈ O, ∃ n ∈ ZFSet.omega.{u},
      ∃ v ∈ ZFSet.omega.{u}, x = ZFSet.pair ξ (ZFSet.pair n v) ∧
        ((∃ p ∈ Pc, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
          ∃ q ∈ Pc, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ ZFSet.pair p q ∈ le) ∨
        ¬ ∃ ζ ∈ O, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R))
      (ZFSet.prod O (ZFSet.prod ZFSet.omega ZFSet.omega)) ∈ N := by
  refine sep_mem' (prod_mem hO (prod_mem omega_mem omega_mem)) ?_
  definable_terms

/-- One step of the iteration keeps the family unbounded. -/
private theorem step {B β : ZFSet.{u}} (hB : B ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf _ hα) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)) {Q : ZFSet.{u}}
    (h : Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega Q B
      (fsEvalRel M.carrier (apply book β)
        (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)))) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  intro D₀ hD₀ htot
  obtain ⟨Γ, hΓ, hΓD, -⟩ := exists_code M hb hbf hα hG hD₀
  let P := fsIterPoset M.carrier book hb hbf (insert β β) hα
  let K := FSCond.res M.carrier G β
  let N := (M.extend _ hK).carrier
  let R := fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hKs : genericSet (FSBook.before M hb hbf hβ) K ∈ N :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hββ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hαM := FSCond.stage_mem hα
  have hβM := FSCond.stage_mem hβ'
  have hfn {p : ZFSet.{u}} (hp : p ∈ P.P) := ((mem_fsDomain hαM).mp hp).2.2.1
  have hval {p ξ : ZFSet.{u}} (hp : p ∈ P.P) (h : ZFSet.pair β ξ ∈ p) : ξ ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 h)).2
  have hRO : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  have hR : R ∈ N := fsEvalRel_mem_ext hsub (apply_mem_codomain hbf hβ) hKs
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hΓM := hΓ.mem
  -- extension of one condition, or of two, to a prescribed last value
  have hext {p q ξ η ζ : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P) (hpK : restrict p β ∈ K)
      (hqK : restrict q β ∈ K) (hpξ : ZFSet.pair β ξ ∈ p) (hqη : ZFSet.pair β η ∈ q)
      (h1 : ZFSet.pair ζ ξ ∈ R) (h2 : ZFSet.pair ζ η ∈ R) : ∃ w ∈ P.P, restrict w β ∈ K ∧
        ZFSet.pair β ζ ∈ w ∧ P.Le w p ∧ P.Le w q := by
    refine FSCond.exists_ext (hβ := hβ) hK hp hq hpK hqK
      (ZFSet.pair_mem_prod.mp (hRO h1)).1 (fun _ ↦ ?_) fun _ ↦ ?_
    · rwa [apply_eq_of_mem (hfn hp) hpξ]
    · rwa [apply_eq_of_mem (hfn hq) hqη]
  have hpass {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : restrict p β ∈ K) :
      ∃ w ∈ P.P, restrict w β ∈ K ∧ P.Le w p ∧ ∃ ξ, ZFSet.pair β ξ ∈ w ∧
        (ZFSet.pair β ξ ∈ p ∨ β ∉ dom p ∧ ξ = ∅) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp hd
      exact ⟨p, hp, hpK, P.le_refl p hp, ξ, hξ, Or.inl hξ⟩
    · obtain ⟨w, hw, hwK, hwβ, hwp, -⟩ := FSCond.exists_ext (hβ := hβ) (hα := hα) hK hp hp hpK hpK
        h0 (fun h ↦ (hd h).elim) fun h ↦ (hd h).elim
      exact ⟨w, hw, hwK, hwp, ∅, hwβ, Or.inr ⟨hd, rfl⟩⟩
  obtain ⟨p₀, hp₀, htotal⟩ := hΓ.exists_forces_total hG fun n hn ↦
    let ⟨v, hv, h⟩ := htot n hn
    ⟨v, hv, (hΓD n hn v hv).mp h⟩
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    FSCond.restrict_mem_res hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- the values allowed by the conditions of the last iterand, and everything away from `ξ₀`
  let D := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u},
    ∃ v ∈ ZFSet.omega.{u}, x = ZFSet.pair ξ (ZFSet.pair n v) ∧
      ((∃ p ∈ P.P, restrict p β ∈ genericSet (FSBook.before M hb hbf hβ) K ∧ ZFSet.pair β ξ ∈ p ∧
        ∃ q ∈ P.P, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ ZFSet.pair p q ∈ P.le) ∨
      ¬ ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R))
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hD : D ∈ N := values_mem (hsub hO) (hsub P.P_mem) (hsub P.le_mem) hKs (hsub hβM)
    (hsub hΓM) (hsub (trans hO hξ₀1)) hR
  have hDm {ξ n v : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n v) ∈ D ↔ ξ ∈ aleph1In M.carrier ∧
      n ∈ ZFSet.omega.{u} ∧ v ∈ ZFSet.omega.{u} ∧
      ((∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
        ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ P.Le p q) ∨
      ¬ ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R) := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, ξ', hξ, n', hn, v', hv, he, h⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      subst h1 h2 h3
      refine ⟨hξ, hn, hv, h.imp_left ?_⟩
      rintro ⟨p, hp, hr, hpξ, q, -, hq⟩
      exact ⟨p, hp, (mem_genericSet hK.subset).mp hr, hpξ, q, hq⟩
    · rintro ⟨hξ, hn, hv, h⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩⟩, ξ, hξ, n, hn, v, hv,
        rfl, h.imp_left ?_⟩
      rintro ⟨p, hp, hr, hpξ, q, hq, hpq⟩
      exact ⟨p, hp, (mem_genericSet hK.subset).mpr hr, hpξ, q, (hΓ.sub n v q hq).2.2, hq, hpq⟩
  -- every condition below `ξ₀` allows a value
  have hex (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ ξ₀ ∈ R) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) :
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair η (ZFSet.pair n v) ∈ D := by
    obtain ⟨p, hp, hpK, hpξ, hpp₁, -⟩ := hext hp₁ hp₁ hp₁K hp₁K hξ₀ hξ₀ hξ hξ
    let E := ZFSet.sep (fun u ↦ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      (∃ v ∈ ZFSet.omega.{u}, ∃ q ∈ P.P, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧
        ZFSet.pair r q ∈ P.le) ∧ u = restrict r β) (fsDomain M.carrier β)
    have hE : E ∈ M.carrier := by
      have hPM := P.P_mem
      have hlM := P.le_mem
      have hpM := trans hPM hp
      have hnM := trans hw hn
      refine sep_mem' (FSBook.before M hb hbf hβ).P_mem ?_
      definable_terms
    obtain ⟨v, hv, hvE, -⟩ := hK.meets_denseBelow hpK hE fun v hv hvp ↦ by
      obtain ⟨hr, hrv, -, hrp⟩ := fsIter_compat_of_le_restrict hα hβ' hββ hp hv hvp
      obtain ⟨j, hj, q, hjq, s, hs, hsr, hsq⟩ := htotal n hn _ hr
        (P.le_trans hrp (P.le_trans hpp₁ hp₁₀))
      have hsv := fsIter_le_restrict hα hβ' hββ hsr
      rw [hrv] at hsv
      have hsv : (FSBook.before M hb hbf hβ).Le (restrict s β) v := hsv
      exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsv.mem_left, s, hs,
        P.le_trans hsr hrp, ⟨j, hj, q, (hΓ.sub n j q hjq).2.2, hjq, hsq⟩, rfl⟩, hsv⟩
    obtain ⟨-, r, hr, hrp, ⟨j, hj, q, hq, hjq, hrq⟩, rfl⟩ := ZFSet.mem_sep.mp hvE
    obtain ⟨η, hη, hηξ⟩ := FSCond.last_rel (hβ := hβ) hK hgood hrp hv hpξ
    exact ⟨η, hηξ, j, hj, hDm.mpr ⟨hval hr hη, hn, hj, .inl ⟨r, hr, hv, hη, q, hjq, hrq⟩⟩⟩
  obtain ⟨ρ, hρ, hkeep⟩ := h.keep D hD fun ξ hξ n hn ↦ by
    by_cases hc : ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R
    · obtain ⟨ζ, hζ, h1, h2⟩ := hc
      obtain ⟨η, hη, v, hv, h3⟩ := hex ζ h2 n hn
      have hη1 := (hDm.mp h3).1
      exact ⟨η, hη1, h.trans η hη1 ζ hζ ξ hξ hη h1, v, hv, h3⟩
    · exact ⟨ξ, hξ, h.refl ξ hξ, ∅, ZFSet.omega_zero,
        hDm.mpr ⟨hξ, hn, ZFSet.omega_zero, .inr hc⟩⟩
  refine ⟨ρ, hρ, fun m hm ↦ ?_⟩
  by_contra hno
  obtain ⟨Z, hZ, hZm⟩ := tail_mem hB (trans hO hρ) hm
  obtain ⟨p, hp, hpp₀, hav⟩ := hΓ.exists_avoid hG hZ hp₀ fun n v hnv q hq hjq ↦ by
    obtain ⟨hn, hv, hmn, h⟩ := (hZm n v).mp hnv
    exact hno ⟨n, hn, hmn, v, hv, (hΓD n hn v hv).mpr ⟨q, hq, hjq⟩, h⟩
  obtain ⟨w, hw, hwK, hwp, ζ, hζ, hζ'⟩ := hpass (hG.subset hp) (hres hp)
  have hζ1 := hval hw hζ
  have hζξ : ZFSet.pair ζ ξ₀ ∈ R := by
    rcases hξ₀' with hd | ⟨-, rfl⟩
    · obtain ⟨ζ', hζw, hrel⟩ := FSCond.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw).2 _ _ _ hζ hζw]
    · exact h.top ζ hζ1 ∅ h0 rfl
  obtain ⟨n, hn, hmn, η, hη, v, hv, hηD, hBρ, θ, hθ, hθη, hθζ⟩ := hkeep ζ hζ1 m hm
  rcases (hDm.mp hηD).2.2.2 with ⟨r, hr, hrK, hrη, q, hjq, hrq⟩ | hc
  · obtain ⟨s, hs, -, -, hsw, hsr⟩ := hext hw hr hwK hrK hζ hrη hθζ hθη
    exact hav n v ((hZm n v).mpr ⟨hn, hv, hmn, hBρ⟩) q hjq
      ⟨s, hs, P.le_trans hsw hwp, P.le_trans hsr hrq⟩
  · exact hc ⟨θ, hθ, hθη, h.trans θ hθ ζ hζ1 ξ₀ hξ₀1 hθζ hζξ⟩

/-- An increasing unbounded family of the ground model remains unbounded at every stage of an
iteration whose iterands are stages as long as the family is unbounded. -/
theorem unbounded_iteration {B Q : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B)
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
      Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B →
        Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega Q B
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine limit M hb hbf hB hinc h0 hα (fun β hβα hδ K hK ↦ ?_) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hβ) K) :=
      hbook β hβ K hK (ih β hβα hβ' K hK)
    obtain ⟨hgood, -⟩ := stageGood M hb hbf hβ hs
    exact step M hb hbf hB hβ hδ hgood hK hL (hs _ hL)

end Iteration

end TopologyByExample.Forcing.CanjarIteration
