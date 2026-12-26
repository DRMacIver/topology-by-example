/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.DifferentStage
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.HechlerIteration.Preserve

/-!
# Preservation of a long unbounded family

An increasing unbounded family of functions, whose length is an ordinal in which countable sets are
bounded, remains unbounded in finite support iterations of the stages of `DifferentStage`. At a
successor step one uses the member of the family given by the stage. At a limit step a name has
countable support, and each index in the support gives an approximation to the named relation at an
earlier step; one member of the family works for all these approximations.

* `Frame.IsDifferentBook.unbounded`: the family remains unbounded.

The proofs are adapted from `TopologyByExample.Forcing.CanjarIteration.Bounding`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

namespace Frame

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
private theorem exists_uniform {N : Set ZFSet.{u}} [TransitiveModel N] {O B S W : ZFSet.{u}}
    (hB : B ∈ N) (hO : O ∈ N)
    (hreg : ∀ K ∈ N, IsCountableIn N K → K ⊆ O → ∃ β ∈ O, K ⊆ β) (hinc : Increasing O B)
    (hS : S ∈ N) (hSc : IsCountableIn N S) (hW : W ∈ N) (h : ∀ γ ∈ S, ∃ ξ ∈ O,
      Hits B ξ fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W) :
    ∃ β ∈ O, ∀ η ∈ O, β ⊆ η → ∀ γ ∈ S,
      Hits B η fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (I := S) (B := O)
    (P := fun γ ξ ↦ Hits B ξ fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W) hS hO (by
      unfold Definable2 Hits
      definable_terms) h
  have hrs : ran F ⊆ O := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2
  obtain ⟨β, hβ, hβF⟩ := hreg _ (ran_mem hF)
    (hasInjectionIn_trans (ran_mem hF) hS hωN (hasInjectionIn_ran_of_func hS hF hFf) hSc) hrs
  refine ⟨β, hβ, fun η hη hle γ hγ ↦ ?_⟩
  have hv := apply_mem_codomain hFf hγ
  exact (hFs γ hγ).up hinc hv hη (hle (hβF (mem_ran.mpr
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

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- Every relation on the natural numbers has a code with countable support. -/
private theorem exists_code {α D : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hccc : HasCCC M.carrier (I.poset book hb hbf α hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) (hD : D ∈ (M.extend _ hG).carrier) :
    ∃ Γ, IsCode (I.poset book hb hbf α hα) Γ ∧
      (∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ D ↔
        ∃ q ∈ G, ZFSet.pair (ZFSet.pair n v) q ∈ Γ) ∧
      ∃ S ∈ M.carrier, IsCountableIn M.carrier S ∧
        ∀ n v q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ → dom q ⊆ S := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωω := prod_mem hω hω
  have hωc : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) :=
    isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega
  let P := I.poset book hb hbf α hα
  have hP := P.P_mem
  have hαM := I.stage_mem hα
  obtain ⟨τ, hτ, hn, rfl⟩ := hD
  obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M P hωω hτ hn
  have hAM := antichainsIn_mem (M := M.carrier) P
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hωω hAM).mp hF
  have hff := isFunction_of_isFunc hFf
  let Γ := ZFSet.sep (fun z ↦ ∃ x ∈ ZFSet.prod ZFSet.omega ZFSet.omega, ∃ q ∈ P.P,
    z = ZFSet.pair x q ∧ ∃ A ∈ antichainsIn M.carrier P, ZFSet.pair x A ∈ F ∧ q ∈ A)
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) P.P)
  have hΓM : Γ ∈ M.carrier := by
    refine sep_mem' (prod_mem hωω hP) ?_
    definable_terms
  have hΓ {x q : ZFSet.{u}} : ZFSet.pair x q ∈ Γ ↔ x ∈ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      q ∈ P.P ∧ q ∈ apply F x := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hx, hq, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hq⟩, x, hx, q,
      hq, rfl, _, apply_mem_codomain hFf hx, pair_apply hFf hx, h⟩⟩
    rintro ⟨-, x', hx, q', hq, he, A, -, hA, hqA⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    subst h1 h2
    exact ⟨hx, hq, (apply_eq_of_mem hff hA).symm ▸ hqA⟩
  -- the conditions which occur, and their domains
  have hR := ran_mem hFM
  have hRc : IsCountableIn M.carrier (ran F) :=
    hasInjectionIn_trans hR hωω hω (hasInjectionIn_ran_of_func hωω hFM hFf) hωc
  let Y := ZFSet.sUnion (ran F)
  have hYM : Y ∈ M.carrier := sUnion_mem hR
  have hYP : Y ⊆ P.P := fun q hq ↦ by
    obtain ⟨A, hA, hq⟩ := ZFSet.mem_sUnion.mp hq
    obtain ⟨x, hx⟩ := mem_ran.mp hA
    exact ((mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2).2.1 hq
  have hYc : IsCountableIn M.carrier Y := isCountableIn_sUnion_of_isCountableIn hR hRc
    fun A hA ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hA
      obtain ⟨h1, h2⟩ := (mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2
      exact hccc _ h1 h2
  have hαP := powersetIn_mem hαM
  let E := ZFSet.sep (fun d ↦ ∃ q ∈ Y, ∀ a ∈ α, a ∈ d ↔ a ∈ dom q) (powersetIn M.carrier α)
  have hE : E ∈ M.carrier := by
    refine sep_mem' hαP ?_
    definable_terms
  have hdom {q : ZFSet.{u}} (hq : q ∈ P.P) : dom q ⊆ α := fun a ha ↦ I.mem_dom_or_lt hα hq ha
  have hEm {d : ZFSet.{u}} (hd : d ∈ E) : ∃ q ∈ Y, d = dom q := by
    obtain ⟨hd, q, hq, h⟩ := ZFSet.mem_sep.mp hd
    have hdα := ((mem_powersetIn hαM).mp hd).2
    exact ⟨q, hq, ZFSet.ext fun a ↦ ⟨fun ha ↦ (h a (hdα ha)).mp ha,
      fun ha ↦ (h a (hdom (hYP hq) ha)).mpr ha⟩⟩
  have hmE {q : ZFSet.{u}} (hq : q ∈ Y) : dom q ∈ E := ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hαM).mpr ⟨dom_mem (trans hYM hq), hdom (hYP hq)⟩, q, hq, fun _ _ ↦ Iff.rfl⟩
  have hEc : IsCountableIn M.carrier E := by
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (I := E) (B := Y)
      (P := fun d q ↦ ∀ a ∈ α, a ∈ d ↔ a ∈ dom q) hE hYM (by
        unfold Definable2
        definable_terms) fun d hd ↦ (ZFSet.mem_sep.mp hd).2
    refine hasInjectionIn_trans hE hYM hω ⟨f, hf, isInjection_of_apply_inj hff
      fun d hd d' hd' he ↦ ?_⟩ hYc
    have h1 := hfs d hd
    have h2 := hfs d' hd'
    rw [← he] at h2
    have hs {d : ZFSet.{u}} (hd : d ∈ E) := ((mem_powersetIn hαM).mp (ZFSet.mem_sep.mp hd).1).2
    exact ZFSet.ext fun a ↦ ⟨fun ha ↦ (h2 a (hs hd ha)).mpr ((h1 a (hs hd ha)).mp ha),
      fun ha ↦ (h1 a (hs hd' ha)).mpr ((h2 a (hs hd' ha)).mp ha)⟩
  refine ⟨Γ, ⟨hΓM, fun n v q h ↦ ?_⟩, fun n hn v hv ↦ ?_, ZFSet.sUnion E, sUnion_mem hE,
    isCountableIn_sUnion_of_isCountableIn hE hEc fun d hd ↦ ?_, fun n v q h ↦ ?_⟩
  · obtain ⟨hx, hq, -⟩ := hΓ.mp h
    exact ⟨(ZFSet.pair_mem_prod.mp hx).1, (ZFSet.pair_mem_prod.mp hx).2, hq⟩
  · have hx := ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩
    rw [hFτ _ hx G hG]
    exact ⟨fun ⟨q, hq, hqG⟩ ↦ ⟨q, hqG, hΓ.mpr ⟨hx, hG.subset hqG, hq⟩⟩,
      fun ⟨q, hqG, h⟩ ↦ ⟨q, (hΓ.mp h).2.2, hqG⟩⟩
  · obtain ⟨q, hq, rfl⟩ := hEm hd
    obtain ⟨n, hn⟩ := ((I.mem_conds hαM).mp (hYP hq)).2.2.2
    exact isCountableIn_of_isFiniteIn (dom_mem (trans hYM hq)) ⟨n, hn⟩
  · obtain ⟨hx, -, hq⟩ := hΓ.mp h
    exact fun a ha ↦ ZFSet.mem_sUnion.mpr ⟨_, hmE (ZFSet.mem_sUnion.mpr
      ⟨_, mem_ran.mpr ⟨_, pair_apply hFf hx⟩, hq⟩), ha⟩

/-- Successors of members of a stage are stages. -/
private theorem succ_stage {α γ : ZFSet.{u}} (hα : α ∈ insert I.L I.L) (hγ : γ ∈ α) :
    insert γ γ ∈ insert I.L I.L := by
  have hγL := I.stage_subset hα hγ
  rcases (ZFSet.isOrdinal_succ (I.L_ord.mem hγL)).mem_trichotomous I.L_ord with h | h | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact h ▸ ZFSet.mem_insert _ _
  · rcases ZFSet.mem_insert_iff.mp h with h | h
    · exact (ZFSet.mem_irrefl _ (h ▸ hγL)).elim
    · exact (ZFSet.mem_asymm h hγL).elim

/-- The relation defined by the restrictions of a code to a stage. -/
private def Row (Γ δ : ZFSet.{u}) (G : Set ZFSet.{u})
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
    (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hΓ : IsCode (I.poset book hb hbf α hα) Γ)
    (hS : ∀ n v q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ → dom q ⊆ S) (hB : B ∈ M.carrier)
    (hξ : ξ ∈ M.carrier)
    (h0L : ∅ ∈ I.L) (h0 : Hits B ξ fun n v ↦ ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ)
    (h1 : ∀ γ ∈ S, γ ∈ α → Hits B ξ (Row Γ (insert γ γ) G)) :
    Hits B ξ fun n v ↦ ∃ q ∈ G, ZFSet.pair (ZFSet.pair n v) q ∈ Γ := by
  intro m hm
  by_contra hno
  obtain ⟨Z, hZ, hZm⟩ := tail_mem hB hξ hm
  obtain ⟨p, hp, -, hav⟩ := hΓ.exists_avoid hG hZ hG.one_mem fun n v hnv q hq hjq ↦ by
    obtain ⟨hn, hv, hmn, h⟩ := (hZm n v).mp hnv
    exact hno ⟨n, hn, hmn, v, hv, ⟨q, hq, hjq⟩, h⟩
  have hpα := hG.subset hp
  have hpd := (I.mem_conds (I.stage_mem hα)).mp hpα
  have hoα := I.ordinal hα
  rcases Hechler.exists_last M (S := S) hpd.2.2.2
    (fun γ hγ ↦ hoα.mem (I.mem_dom_or_lt hα hpα hγ)) with h | ⟨γ, hγ, hγS, h⟩
  · obtain ⟨n, hn, hmn, v, hv, ⟨q, hjq⟩, hB'⟩ := h0 m hm
    refine hav n v ((hZm n v).mpr ⟨hn, hv, hmn, hB'⟩) q hjq ?_
    have h02 : (∅ : ZFSet.{u}) ∈ insert I.L I.L :=
      ZFSet.mem_insert_of_mem _ h0L
    have hr (r : ZFSet.{u}) : restrict r ∅ = ∅ :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ by
        obtain ⟨-, a, ha, -⟩ := mem_restrict.mp hz
        exact ZFSet.notMem_empty a ha
    have hP0 := (I.poset book hb hbf ∅ h02).one_mem_P
    refine I.compat_of_restrict hb hbf (ZFSet.empty_subset _) h02 hpα (hΓ.sub n v q hjq).2.2
      (fun γ hγ ↦ ?_) hP0 ?_ ?_
    · obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hγ
      exact (h γ h2 (hS n v q hjq h3)).elim
    · rw [hr]
      exact (I.poset book hb hbf ∅ h02).le_refl _ hP0
    · rw [hr]
      exact (I.poset book hb hbf ∅ h02).le_refl _ hP0
  · have hγα := I.mem_dom_or_lt hα hpα hγ
    obtain ⟨n, hn, hmn, v, hv, ⟨q, hjq, hqG⟩, hB'⟩ := h1 γ hγS hγα m hm
    refine hav n v ((hZm n v).mpr ⟨hn, hv, hmn, hB'⟩) q hjq ?_
    have hs : insert γ γ ⊆ α := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hγα
      · exact hoα.isTransitive _ hγα hx
    have hδ := succ_stage I hα hγα
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hqG
    have hqα := (hΓ.sub n v q hjq).2.2
    have h2 := I.iter_le_restrict hα hδ hs hrp
    have h3 := I.iter_le_restrict hα hδ hs hrq
    rw [I.restrict_eq_self (I.stage_mem hδ) (I.restrict_mem_conds
      (I.stage_mem hα) (I.stage_mem hδ) hs hqα)] at h3
    exact I.compat_of_restrict hb hbf hs hδ hpα hqα (fun x hx ↦
      h x (ZFSet.mem_inter.mp hx).1 (hS n v q hjq (ZFSet.mem_inter.mp hx).2))
      (I.restrict_mem_res hb hbf hG hs hδ hr).2 h2 h3

/-- The family is unbounded at a stage if it is unbounded in the ground model and at the successor
of each earlier stage. -/
private theorem limit {B α : ZFSet.{u}} (hB : B ∈ M.carrier) (h0L : ∅ ∈ I.L)
    (hWl : ∀ ξ ∈ I.W, insert ξ ξ ∈ I.W) (hWo : ZFSet.IsOrdinal I.W)
    (hinc : Increasing I.W B)
    (h0 : Unbounded M.carrier I.W B)
    (hα : α ∈ insert I.L I.L) (hccc : HasCCC M.carrier (I.poset book hb hbf α hα))
    (h : ∀ γ ∈ α, ∀ (hγ : insert γ γ ∈ insert I.L I.L)
      (K : Set ZFSet.{u}) (hK : IsGeneric (I.poset book hb hbf _ hγ) K),
      Unbounded (M.extend _ hK).carrier I.W B)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hreg : ∀ K ∈ (M.extend _ hG).carrier, IsCountableIn (M.extend _ hG).carrier K → K ⊆ I.W →
      ∃ β ∈ I.W, K ⊆ β) :
    Unbounded (M.extend _ hG).carrier I.W B := by
  intro D hD htot
  obtain ⟨Γ, hΓ, hΓD, S, hS, hSc, hΓS⟩ := exists_code I hb hbf hα hccc hG hD
  have hΓM := hΓ.mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP : I.conds α ∈ M.carrier := (I.poset book hb hbf α hα).P_mem
  have hαM := I.stage_mem hα
  have hoα := I.ordinal hα
  have htot' (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) : ∃ v ∈ ZFSet.omega.{u}, ∃ q ∈ G,
      ZFSet.pair (ZFSet.pair n v) q ∈ Γ :=
    let ⟨v, hv, h⟩ := htot n hn
    ⟨v, hv, (hΓD n hn v hv).mp h⟩
  -- the approximation in the ground model
  obtain ⟨ξ₀, hξ₀, hc₀⟩ := by
    let X := ZFSet.sep (fun z ↦ ∃ q ∈ I.conds α, ZFSet.pair z q ∈ Γ)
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
  have hrow (γ : ZFSet.{u}) (hγ : γ ∈ S') : ∃ ξ ∈ I.W,
      Hits B ξ (Row Γ (insert γ γ) G) := by
    have hγα := (ZFSet.mem_inter.mp hγ).2
    have hδ := succ_stage I hα hγα
    have hδM := I.stage_mem hδ
    have hK := I.iter_generic_restrict hb hbf hα hδ (hle hγα) hG
    let K := {p | p ∈ G ∧ p ∈ I.conds (insert γ γ)}
    have hsubK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hKs : genericSet _ K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hP' := hsubK hP
    have hΓ' := hsubK hΓM
    have hδ' := hsubK hδM
    let Y := ZFSet.sep (fun z ↦ ∃ q ∈ I.conds α, ZFSet.pair z q ∈ Γ ∧
      restrict q (insert γ γ) ∈ genericSet (I.poset book hb hbf _ hδ) K)
        (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hY : Y ∈ (M.extend _ hK).carrier := by
      refine sep_mem' (hsubK (prod_mem hw hw)) ?_
      definable_terms
    obtain ⟨ξ, hξ, hc⟩ := h γ hγα hδ _ hK Y hY fun n hn ↦ by
      obtain ⟨v, hv, q, hq, hjq⟩ := htot' n hn
      exact ⟨v, hv, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, q, hG.subset hq, hjq,
        (mem_genericSet hK.subset).mpr (I.restrict_mem_res hb hbf hG (hle hγα) hδ hq)⟩⟩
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
    x = ZFSet.pair γ (ZFSet.pair n v) ∧ ∃ q ∈ I.conds α,
      ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧
        restrict q (insert γ γ) ∈ genericSet (I.poset book hb hbf α hα) G)
    (ZFSet.prod S' (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hW : W ∈ (M.extend _ hG).carrier := by
    refine sep_mem' (prod_mem hSx (prod_mem hwx hwx)) ?_
    definable_terms
  have hWm {γ n v : ZFSet.{u}} (hγ : γ ∈ S') (hn : n ∈ ZFSet.omega.{u})
      (hv : v ∈ ZFSet.omega.{u}) : ZFSet.pair γ (ZFSet.pair n v) ∈ W ↔
        Row Γ (insert γ γ) G n v := by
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
    (hsub I.W_mem) hreg hinc hSx hSc' hW fun γ hγ ↦ by
      obtain ⟨ξ, hξ, h⟩ := hrow γ hγ
      exact ⟨ξ, hξ, h.mono fun n hn v hv ↦ (hWm hγ hn hv).mpr⟩
  obtain ⟨ξ, hξ, h₀ξ, h₁ξ⟩ : ∃ ξ ∈ I.W, ξ₀ ∈ ξ ∧ ξ₁ ⊆ ξ := by
    rcases (hWo.mem hξ₀).subset_total (hWo.mem hξ₁) with h | h
    · refine ⟨_, hWl _ hξ₁, ?_, fun x hx ↦ ZFSet.mem_insert_of_mem _ hx⟩
      rcases (hWo.mem hξ₀).mem_trichotomous (hWo.mem hξ₁) with h' | rfl | h'
      · exact ZFSet.mem_insert_of_mem _ h'
      · exact ZFSet.mem_insert _ _
      · exact (ZFSet.mem_irrefl _ (h h')).elim
    · exact ⟨_, hWl _ hξ₀, ZFSet.mem_insert _ _, fun x hx ↦ ZFSet.mem_insert_of_mem _ (h hx)⟩
  refine ⟨ξ, hξ, (limit_hit I hb hbf hα hG hΓ hΓS hB (trans I.W_mem hξ) h0L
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
private theorem unbounded_step {B β : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hβ : β ∈ I.L)
    (hα : insert β β ∈ insert I.L I.L)
    (hgood : I.Good β (I.le book β) (apply book β))
    (hccc : HasCCC M.carrier (I.poset book hb hbf _ hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf _ hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β)) {Q : ZFSet.{u}}
    (h : DifferentStage (M.extend _ hK).carrier I.W ZFSet.omega Q B
      (I.eval (apply book β)
        (genericSet (I.before hb hbf hβ) (I.res G β)))) :
    Unbounded (M.extend _ hG).carrier I.W B := by
  intro D₀ hD₀ htot
  obtain ⟨Γ, hΓ, hΓD, -⟩ := exists_code I hb hbf hα hccc hG hD₀
  let P := I.poset book hb hbf (insert β β) hα
  let K := I.res G β
  let N := (M.extend _ hK).carrier
  let R := I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hO : I.W ∈ M.carrier := I.W_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hKs : genericSet (I.before hb hbf hβ) K ∈ N :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hββ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  have hαM := I.stage_mem hα
  have hβM := I.stage_mem hβ'
  have hfn {p : ZFSet.{u}} (hp : p ∈ P.P) := ((I.mem_conds hαM).mp hp).2.2.1
  have hval {p ξ : ZFSet.{u}} (hp : p ∈ P.P) (h : ZFSet.pair β ξ ∈ p) : ξ ∈ I.W :=
    (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hp).2.1 h)).2
  have hRO : R ⊆ ZFSet.prod I.W I.W := ZFSet.sep_subset
  have hR : R ∈ N := I.eval_mem_ext hsub (apply_mem_codomain hbf hβ) hKs
  have h0 : (∅ : ZFSet.{u}) ∈ I.W := I.zero
  have hΓM := hΓ.mem
  -- extension of one condition, or of two, to a prescribed last value
  have hext {p q ξ η ζ : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P) (hpK : restrict p β ∈ K)
      (hqK : restrict q β ∈ K) (hpξ : ZFSet.pair β ξ ∈ p) (hqη : ZFSet.pair β η ∈ q)
      (h1 : ZFSet.pair ζ ξ ∈ R) (h2 : ZFSet.pair ζ η ∈ R) : ∃ w ∈ P.P, restrict w β ∈ K ∧
        ZFSet.pair β ζ ∈ w ∧ P.Le w p ∧ P.Le w q := by
    refine I.exists_ext (hβ := hβ) (hα := hα) hK hp hq hpK hqK
      (ZFSet.pair_mem_prod.mp (hRO h1)).1 (fun _ ↦ ?_) fun _ ↦ ?_
    · rwa [apply_eq_of_mem (hfn hp) hpξ]
    · rwa [apply_eq_of_mem (hfn hq) hqη]
  have hpass {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : restrict p β ∈ K) :
      ∃ w ∈ P.P, restrict w β ∈ K ∧ P.Le w p ∧ ∃ ξ, ZFSet.pair β ξ ∈ w ∧
        (ZFSet.pair β ξ ∈ p ∨ β ∉ dom p ∧ ξ = ∅) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp hd
      exact ⟨p, hp, hpK, P.le_refl p hp, ξ, hξ, Or.inl hξ⟩
    · obtain ⟨w, hw, hwK, hwβ, hwp, -⟩ := I.exists_ext (hβ := hβ) (hα := hα) hK hp hp hpK hpK
        h0 (fun h ↦ (hd h).elim) fun h ↦ (hd h).elim
      exact ⟨w, hw, hwK, hwp, ∅, hwβ, Or.inr ⟨hd, rfl⟩⟩
  obtain ⟨p₀, hp₀, htotal⟩ := hΓ.exists_forces_total hG fun n hn ↦
    let ⟨v, hv, h⟩ := htot n hn
    ⟨v, hv, (hΓD n hn v hv).mp h⟩
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    I.restrict_mem_res hb hbf hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- the values allowed by the conditions of the last iterand, and everything away from `ξ₀`
  let D := ZFSet.sep (fun x ↦ ∃ ξ ∈ I.W, ∃ n ∈ ZFSet.omega.{u},
    ∃ v ∈ ZFSet.omega.{u}, x = ZFSet.pair ξ (ZFSet.pair n v) ∧
      ((∃ p ∈ P.P, restrict p β ∈ genericSet (I.before hb hbf hβ) K ∧ ZFSet.pair β ξ ∈ p ∧
        ∃ q ∈ P.P, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ ZFSet.pair p q ∈ P.le) ∨
      ¬ ∃ ζ ∈ I.W, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R))
    (ZFSet.prod I.W (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hD : D ∈ N := values_mem (hsub hO) (hsub P.P_mem) (hsub P.le_mem) hKs (hsub hβM)
    (hsub hΓM) (hsub (trans hO hξ₀1)) hR
  have hDm {ξ n v : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n v) ∈ D ↔ ξ ∈ I.W ∧
      n ∈ ZFSet.omega.{u} ∧ v ∈ ZFSet.omega.{u} ∧
      ((∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
        ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ P.Le p q) ∨
      ¬ ∃ ζ ∈ I.W, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R) := by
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
        ZFSet.pair r q ∈ P.le) ∧ u = restrict r β) (I.conds β)
    have hE : E ∈ M.carrier := by
      have hPM := P.P_mem
      have hlM := P.le_mem
      have hpM := trans hPM hp
      have hnM := trans hw hn
      refine sep_mem' (I.before hb hbf hβ).P_mem ?_
      definable_terms
    obtain ⟨v, hv, hvE, -⟩ := hK.meets_denseBelow hpK hE fun v hv hvp ↦ by
      obtain ⟨hr, hrv, -, hrp⟩ := I.iter_compat_of_le_restrict hα hβ' hββ hp hv hvp
      obtain ⟨j, hj, q, hjq, s, hs, hsr, hsq⟩ := htotal n hn _ hr
        (P.le_trans hrp (P.le_trans hpp₁ hp₁₀))
      have hsv := I.iter_le_restrict hα hβ' hββ hsr
      rw [hrv] at hsv
      have hsv : (I.before hb hbf hβ).Le (restrict s β) v := hsv
      exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsv.mem_left, s, hs,
        P.le_trans hsr hrp, ⟨j, hj, q, (hΓ.sub n j q hjq).2.2, hjq, hsq⟩, rfl⟩, hsv⟩
    obtain ⟨-, r, hr, hrp, ⟨j, hj, q, hq, hjq, hrq⟩, rfl⟩ := ZFSet.mem_sep.mp hvE
    obtain ⟨η, hη, hηξ⟩ := I.last_rel (hβ := hβ) hK hgood hrp hv hpξ
    exact ⟨η, hηξ, j, hj, hDm.mpr ⟨hval hr hη, hn, hj, .inl ⟨r, hr, hv, hη, q, hjq, hrq⟩⟩⟩
  obtain ⟨ρ, hρ, hkeep⟩ := h.keep D hD fun ξ hξ n hn ↦ by
    by_cases hc : ∃ ζ ∈ I.W, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R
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
    · obtain ⟨ζ', hζw, hrel⟩ := I.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw).2 _ _ _ hζ hζw]
    · exact h.top ζ hζ1 ∅ h0 rfl
  obtain ⟨n, hn, hmn, η, hη, v, hv, hηD, hBρ, θ, hθ, hθη, hθζ⟩ := hkeep ζ hζ1 m hm
  rcases (hDm.mp hηD).2.2.2 with ⟨r, hr, hrK, hrη, q, hjq, hrq⟩ | hc
  · obtain ⟨s, hs, -, -, hsw, hsr⟩ := hext hw hr hwK hrK hζ hrη hθζ hθη
    exact hav n v ((hZm n v).mpr ⟨hn, hv, hmn, hBρ⟩) q hjq
      ⟨s, hs, P.le_trans hsw hwp, P.le_trans hsr hrq⟩
  · exact hc ⟨θ, hθ, hθη, h.trans θ hθ ζ hζ1 ξ₀ hξ₀1 hθζ hζξ⟩

/-- An increasing unbounded family of the first model, indexed by the ordinal `W`, remains unbounded
at every stage of an iteration whose iterands are stages as long as the family is unbounded. Here
countable subsets of `W` are bounded in all the extensions. -/
theorem IsDifferentBook.unbounded {B : ZFSet.{u}} (h : I.IsDifferentBook B hb hbf)
    (hB : B ∈ M.carrier) (h0L : ∅ ∈ I.L) (hWl : ∀ ξ ∈ I.W, insert ξ ξ ∈ I.W)
    (hWo : ZFSet.IsOrdinal I.W)
    (hreg : ∀ (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L) (G : Set ZFSet.{u})
      (hG : IsGeneric (I.poset book hb hbf α hα) G), ∀ K ∈ (M.extend _ hG).carrier,
        IsCountableIn (M.extend _ hG).carrier K → K ⊆ I.W → ∃ β ∈ I.W, K ⊆ β)
    (hinc : Increasing I.W B) (h0 : Unbounded M.carrier I.W B)
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L)
    (G : Set ZFSet.{u}) (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    Unbounded (M.extend _ hG).carrier I.W B := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine limit I hb hbf hB h0L hWl hWo hinc h0 hα (h.ccc hα) (fun β hβα hδ K hK ↦ ?_) hG
      (hreg α hα G hG)
    have hβ := I.stage_subset hα hβα
    have hβ' := ZFSet.mem_insert_of_mem I.L hβ
    have hL := I.iter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    exact unbounded_step I hb hbf hB hβ hδ (h β hβ).1 (h.ccc hδ) hK hL
      ((h β hβ).2.2 _ hL (ih β hβα hβ' _ hL))

end Iteration

end Frame

end TopologyByExample.Forcing
