/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.Submodels.CountableModel
public import TopologyByExample.Forcing.SymmetricSystems.Poset

/-!
# The main lemma

Let `K` be a countable elementary submodel which contains the parameter, and let a condition `p`
contain the model `K ∩ H(ℵ₂)`. If `(p, t)` belongs to a set `Z ∈ K` of pairs of a condition and an
element of the ccc poset `S`, then some `(q, s) ∈ Z ∩ K` is compatible with `(p, t)`.

The points of `p` from the level of `K` on are replaced one by one by points in `K`. The set of the
finite sets of points which come from `Z` is reflected through the models of `p`, from the top
downwards (`exists_iterate_down`). Then points in `K` are chosen from the bottom upwards
(`exists_points`).

* `Sys.param`: the parameter.
* `Sys.main_lemma`: the lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.SymmetricSystems.Sys

open Forcing TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E : Sys V} {M C a s t θ K Z x y z : ZFSet.{u}}

/-! ### Reflection of sets of points -/

/-- The set of the points of a list of elements. -/
noncomputable def points (L : List (Elt E)) : ZFSet.{u} :=
  L.foldl (fun a c ↦ insert c.point a) ∅

theorem points_append (L : List (Elt E)) (c : Elt E) :
    points (L ++ [c]) = insert c.point (points L) := by
  simp [points]

theorem mem_points {L : List (Elt E)} : x ∈ points L ↔ ∃ c ∈ L, c.point = x := by
  induction L using List.reverseRecOn with
  | nil => simp [points]
  | append_singleton L c ih =>
    rw [points_append, ZFSet.mem_insert_iff, ih]
    simp only [List.mem_append, List.mem_singleton]
    grind

theorem points_mem_fins (L : List (Elt E)) : points L ∈ fins V := by
  refine mem_fins.mpr ⟨fun x hx ↦ ?_, ?_⟩
  · obtain ⟨c, -, rfl⟩ := mem_points.mp hx
    exact c.point_mem
  · refine (L.finite_toSet.image Elt.point).subset fun x hx ↦ ?_
    obtain ⟨c, hc, rfl⟩ := mem_points.mp hx
    exact ⟨c, hc, rfl⟩

theorem points_mem_model (hM : IsModel E M) {L : List (Elt E)} (h : ∀ c ∈ L, c.point ∈ M) :
    points L ∈ M := by
  induction L using List.reverseRecOn with
  | nil => exact hM.empty_mem
  | append_singleton L c ih =>
    rw [points_append]
    exact hM.insert_mem (h c (by simp)) (ih fun d hd ↦ h d (by simp [hd]))

theorem insert_mem_fins (ha : a ∈ fins V) (hx : x ∈ aleph1In V) : insert x a ∈ fins V := by
  obtain ⟨hs, hf⟩ := mem_fins.mp ha
  refine mem_fins.mpr ⟨fun z hz ↦ ?_, (hf.insert x).subset fun z hz ↦ ZFSet.mem_insert_iff.mp hz⟩
  obtain rfl | hz := ZFSet.mem_insert_iff.mp hz
  exacts [hx, hs hz]

theorem down_mem_model (hM : IsModel E M) (hC : C ∈ M) (n : ℕ) :
    E.toData.down^[n] C ∈ M := by
  induction n with
  | zero => exact hC
  | succ n ih =>
    rw [Function.iterate_succ_apply', ← E.down_eq _ (hM.sub ih)]
    exact hM.closed 7 _ ih ∅ hM.empty_mem

/-- **Reflection downwards.** A set of names, which belongs to the first model of a chain, and which
is reached by the points of the chain, remains nonempty when it is reflected through the chain. -/
theorem exists_iterate_down (hM : IsModel E M) (L : List (Elt E)) (hp : L.Pairwise E.system.mem)
    (hL : ∀ c ∈ L, E.system.ok c ∧ M ⊆ c.carrier) (hC : C ∈ M) (ht : t ∈ E.S.P)
    (h : ZFSet.pair (points L) t ∈ C) :
    ∃ s ∈ E.S.P, E.S.Le s t ∧ ZFSet.pair ∅ s ∈ E.toData.down^[L.length] C := by
  induction L using List.reverseRecOn generalizing C t with
  | nil => exact ⟨t, ht, .refl ht, h⟩
  | append_singleton L c ih =>
    obtain ⟨hp, -, hc⟩ := List.pairwise_append.mp hp
    obtain ⟨hok, hMc⟩ := hL c (by simp)
    have hcm := c.isModel
    have ha := points_mem_model hcm fun d hd ↦ (hc d hd c (by simp)).2
    have hCc := hMc hC
    have ha' := hcm.sub ha
    have hCH := hM.sub hC
    obtain ⟨hγ, hlev⟩ := E.level C hCH _ ha'
    rw [points_append] at h
    obtain ⟨t', ht', hle, hpos⟩ := hlev t ht c.point c.point_mem (E.ok_anti _ _ _
      (fun ξ hξ ↦ ZFSet.mem_inter.mpr ⟨hcm.ord_subset (hcm.closed 6 _ hCc _ ha) hγ hξ,
        isOrdinal_aleph1In.isTransitive _ hγ hξ⟩) hγ hcm.height_mem hok) h
    obtain ⟨s, hs, hle', h'⟩ := ih hp (fun d hd ↦ hL d (by simp [hd]))
      (down_mem_model hM hC 1) ht' (E.toData.mem_down.mpr ⟨points_mem_fins L, ht', hpos⟩)
    refine ⟨s, hs, hle'.trans hle, ?_⟩
    rwa [List.length_append, List.length_singleton, Function.iterate_succ_apply]

/-- **Choice upwards.** Points can be chosen in the model, in finitely many given interiors of
neighbourhoods. -/
theorem exists_points (hM : IsModel E M) {J : ZFSet.{u}} (hJ : J ∈ fins V) (hx : x ∈ aleph1In V)
    (hok : ZFSet.pair (M ∩ aleph1In V) x ∈ E.ok) (hxJ : ∀ j ∈ J, ZFSet.pair x j ∈ E.inn)
    (hC : C ∈ M) (n : ℕ) (ha : a ∈ M) (haf : a ∈ fins V)
    (haJ : ∀ y ∈ a, ∀ j ∈ J, ZFSet.pair y j ∈ E.inn) (ht : t ∈ M) (htS : t ∈ E.S.P)
    (h : ZFSet.pair a t ∈ E.toData.down^[n] C) :
    ∃ b ∈ M, b ∈ fins V ∧ (∀ y ∈ b, ∀ j ∈ J, ZFSet.pair y j ∈ E.inn) ∧ ∃ s ∈ M, s ∈ E.S.P ∧
      E.S.Le t s ∧ ZFSet.pair b s ∈ C := by
  induction n generalizing a t with
  | zero => exact ⟨a, ha, haf, haJ, t, ht, htS, .refl htS, h⟩
  | succ n ih =>
    rw [Function.iterate_succ_apply'] at h
    have hD := down_mem_model hM hC n
    set D := E.toData.down^[n] C
    have hDH := hM.sub hD
    obtain ⟨-, -, hpos⟩ := E.toData.mem_down.mp h
    obtain ⟨c, hc, γ, hγ, he, hcc, hc1, hcy, hcx⟩ :=
      E.witness D hDH a (hM.sub ha) t (hM.sub ht) hpos
    obtain ⟨hcM, hγM⟩ := hM.unpair (he ▸ hM.closed 8 D hD _ (hM.pair_mem ha ht))
    obtain ⟨y, hy, hyJ⟩ := hcx x hx (E.ok_anti _ _ _ (fun ξ hξ ↦ ZFSet.mem_inter.mpr
      ⟨hM.ord_subset hγM hγ hξ, isOrdinal_aleph1In.isTransitive _ hγ hξ⟩) hγ hM.height_mem hok)
      J hJ hxJ
    have hyM := hM.subset_of_countable hcM hcc hy
    have hia := hM.insert_mem hyM ha
    obtain ⟨hs, hts, hsD⟩ := E.up D hDH _ (hM.sub hia) t (hM.sub ht) (hcy y hy)
    obtain ⟨b, hb, hbf, hbJ, s, hsM, hsS, hle, hbC⟩ := ih hia (insert_mem_fins haf (hc1 hy))
      (fun z hz ↦ by
        obtain rfl | hz := ZFSet.mem_insert_iff.mp hz
        exacts [hyJ, haJ z hz]) (hM.closed 9 D hD _ (hM.pair_mem hia ht)) hs hsD
    exact ⟨b, hb, hbf, hbJ, s, hsM, hsS, hts.trans hle, hbC⟩

/-! ### The parameter -/

variable (E)

/-- The set which describes the extensions of conditions. -/
noncomputable def ext : ZFSet.{u} := (exists_extends E).choose

/-- The parameter contained in the submodels. -/
noncomputable def param : ZFSet.{u} :=
  ZFSet.pair (aleph1In V)
    (ZFSet.pair (PartitionForcing.Small V) (ZFSet.pair E.Φ (ZFSet.pair (fins V)
    (ZFSet.pair E.S.P (ZFSet.pair E.conds (ZFSet.pair E.ext (ZFSet.pair (ZFSet.prod (fins V) E.S.P)
      (ZFSet.pair (ZFSet.prod E.conds (fins V)) (ZFSet.prod E.conds E.S.P)))))))))

theorem param_mem : E.param ∈ V := by
  have h₁ := E.conds_mem
  have h₂ := E.S.P_mem
  have h₃ := fins_mem (V := V)
  exact pair_mem aleph1In_mem (pair_mem hered_mem (pair_mem E.Φ_mem (pair_mem h₃ (pair_mem h₂
    (pair_mem h₁ (pair_mem (exists_extends E).choose_spec.1 (pair_mem (prod_mem h₃ h₂)
      (pair_mem (prod_mem h₁ h₃) (prod_mem h₁ h₂)))))))))

variable {E}

theorem mem_ext {q r : Finset (Elt E)} (ha : a ∈ fins V) :
    ZFSet.pair (codes q) (ZFSet.pair (codes r) a) ∈ E.ext ↔ Extends q r a :=
  (exists_extends E).choose_spec.2.2 q r a ha

/-- The submodel contains the components of the parameter. -/
structure Good (E : Sys V) (θ K : ZFSet.{u}) : Prop extends Model V θ K where
  /-- The set `H(ℵ₂)`. -/
  hered : PartitionForcing.Small V ∈ K
  /-- The function which codes the operations. -/
  Φ : E.Φ ∈ K
  /-- The finite sets of countable ordinals. -/
  fins : fins V ∈ K
  /-- The ccc poset. -/
  S : E.S.P ∈ K
  /-- The conditions. -/
  conds : E.conds ∈ K
  /-- The extensions. -/
  ext : E.ext ∈ K
  /-- The pairs of a finite set of ordinals and an element of the ccc poset. -/
  finsS : ZFSet.prod (SymmetricSystems.fins V) E.S.P ∈ K
  /-- The pairs of a condition and a finite set of ordinals. -/
  condsF : ZFSet.prod E.conds (SymmetricSystems.fins V) ∈ K
  /-- The pairs of a condition and an element of the ccc poset. -/
  condsS : ZFSet.prod E.conds E.S.P ∈ K

theorem good_of_param (hK : Model V θ K) (h : E.param ∈ K) : Good E θ K := by
  obtain ⟨-, h⟩ := hK.unpair h
  obtain ⟨h₁, h⟩ := hK.unpair h
  obtain ⟨h₂, h⟩ := hK.unpair h
  obtain ⟨h₃, h⟩ := hK.unpair h
  obtain ⟨h₄, h⟩ := hK.unpair h
  obtain ⟨h₅, h⟩ := hK.unpair h
  obtain ⟨h₆, h⟩ := hK.unpair h
  obtain ⟨h₇, h⟩ := hK.unpair h
  obtain ⟨h₈, h₉⟩ := hK.unpair h
  exact ⟨hK, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈, h₉⟩

/-- The part of the submodel in `H(ℵ₂)` is a model. -/
theorem Good.isModel (hK : Good E θ K) : IsModel E (K ∩ PartitionForcing.Small V) := by
  have hKV := hK.elem.1
  have hV := inter_mem hKV (hered_mem (V := V))
  have hω := hK.omega_mem hK.hered
  have hωc : IsCountableIn V ZFSet.omega := hasInjectionIn_of_subset omega_mem fun _ h ↦ h
  refine ⟨hV, fun x hx ↦ (ZFSet.mem_inter.mp hx).2, isCountableIn_of_subset hV hKV
    (fun x hx ↦ (ZFSet.mem_inter.mp hx).1) hK.elem.2.1, fun n ↦ ZFSet.mem_inter.mpr
    ⟨hK.countable_subset hω hωc (zfNat_mem_omega n), omega_sub_hered n⟩, fun n x hx y hy ↦ ?_⟩
  obtain ⟨hx, hx'⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨hy, hy'⟩ := ZFSet.mem_inter.mp hy
  have hn := hK.countable_subset hω hωc (zfNat_mem_omega n)
  have hz := hK.pair (hK.pair hn hx) hy
  have hvH : op E.Φ n x y ∈ PartitionForcing.Small V := apply_mem_codomain E.Φ_func
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hx'⟩, hy'⟩)
  obtain ⟨v, hv, -, h⟩ := hK.witness hK.hered (P := fun v ↦ ZFSet.pair
    (ZFSet.pair (ZFSet.pair (zfNat n) x) y) v ∈ E.Φ) (PureDelta0.pair_mem 1 0 2)
    [ZFSet.pair (ZFSet.pair (zfNat n) x) y, E.Φ] (by simp [hz, hK.Φ]) (fun _ _ ↦ Iff.rfl)
    ⟨_, hvH, (pair_mem_Φ hx' hy').mpr rfl⟩
  exact ZFSet.mem_inter.mpr ⟨(pair_mem_Φ hx' hy').mp h ▸ hv, hvH⟩

/-- The elements of a condition in the submodel belong to the model of the submodel. -/
theorem Good.mem_of_codes (hK : Good E θ K) {q : Finset (Elt E)} (hq : codes q ∈ K) {b : Elt E}
    (hb : b ∈ q) : b.carrier ∈ K ∩ PartitionForcing.Small V ∧
      b.point ∈ K ∩ PartitionForcing.Small V := by
  have hc := hK.countable_subset hq (isCountableIn_of_isFiniteIn (trans hK.elem.1 hq)
    ((mem_finSubsetsIn E.elts_mem).mp (codes_mem_fin q)).2.2) (code_mem_codes.mpr hb)
  obtain ⟨h₁, h₂⟩ := hK.unpair hc
  exact ⟨ZFSet.mem_inter.mpr ⟨h₁, b.isModel.mem_hered⟩,
    ZFSet.mem_inter.mpr ⟨h₂, hered_trans aleph1_mem_hered b.point_mem⟩⟩

theorem Good.codes_mem (hK : Good E θ K) {q : Finset (Elt E)}
    (h : ∀ b ∈ q, b.carrier ∈ K ∧ b.point ∈ K) : codes q ∈ K := by
  refine hK.finite_mem hK.hered (finite_codes q) fun z hz ↦ ?_
  obtain ⟨b, hb, rfl⟩ := mem_codes.mp hz
  exact hK.pair (h b hb).1 (h b hb).2

/-! ### The main lemma -/

/-- **The main lemma.** Let a condition `p` contain the model of the submodel `K`, and let
`(p, t) ∈ Z ∈ K`. Then some `(q, s) ∈ Z ∩ K` is compatible with `(p, t)`. -/
theorem main_lemma (hK : Good E θ K) (hZ : Z ∈ K) {p : Finset (Elt E)}
    (hp : IsCondition E.system p) {N : Elt E} (hN : N ∈ p)
    (hNK : N.carrier = K ∩ PartitionForcing.Small V) (ht : t ∈ E.S.P)
    (hpt : ZFSet.pair (codes p) t ∈ Z) :
    ∃ q : Finset (Elt E), IsCondition E.system q ∧ codes q ∈ K ∧ ∃ s ∈ K, s ∈ E.S.P ∧
      ZFSet.pair (codes q) s ∈ Z ∧ E.S.Compat s t ∧
        ∃ v, IsCondition E.system v ∧ Below E.system v p ∧ Below E.system v q := by
  classical
  have hM := hK.isModel
  have hMK {x} (hx : x ∈ K ∩ PartitionForcing.Small V) := (ZFSet.mem_inter.mp hx).1
  let r := trace E.system p N
  have hr : IsCondition E.system r := hp.isCondition_trace hN
  have hrK : codes r ∈ K := hK.codes_mem fun b hb ↦ by
    obtain ⟨-, h₁, h₂⟩ := mem_trace.mp hb
    exact ⟨hMK (hNK ▸ h₁), hMK (hNK ▸ h₂)⟩
  -- the finite sets of points which come from `Z`
  let C := ZFSet.sep (fun z ↦ ∃ a ∈ SymmetricSystems.fins V, ∃ t ∈ E.S.P, z = ZFSet.pair a t ∧
    ∃ q ∈ E.conds, ∃ w ∈ ZFSet.prod E.conds (SymmetricSystems.fins V), w = ZFSet.pair (codes r) a ∧
      ZFSet.pair q w ∈ E.ext ∧ ZFSet.pair q t ∈ Z) (ZFSet.prod (SymmetricSystems.fins V) E.S.P)
  have hCK : C ∈ K := by
    refine hK.sep hK.finsS (R := fun ρ ↦ ∃ a ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair a t ∧
      ∃ q ∈ ρ 3, ∃ w ∈ ρ 4, w = ZFSet.pair (ρ 5) a ∧ ZFSet.pair q w ∈ ρ 6 ∧
        ZFSet.pair q t ∈ ρ 7) ?_ [SymmetricSystems.fins V, E.S.P, E.conds,
      ZFSet.prod E.conds (SymmetricSystems.fins V), codes r, E.ext, Z] ?_ fun _ _ ↦ Iff.rfl
    · refine .bex 1 (.bex 3 (.and (PureDelta0.isPair 1 0 2) (.bex 5 (.bex 7 (.and
        (PureDelta0.isPair 9 3 0)
        (.and (PureDelta0.pair_mem 1 0 10) (PureDelta0.pair_mem 1 2 11)))))))
    · simp [hK.fins, hK.S, hK.conds, hK.condsF, hrK, hK.ext, hZ]
  have hC {a t} : ZFSet.pair a t ∈ C ↔ a ∈ SymmetricSystems.fins V ∧ t ∈ E.S.P ∧
      ∃ q : Finset (Elt E), Extends q r a ∧ ZFSet.pair (codes q) t ∈ Z := by
    simp only [C, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨ha, ht⟩, a', -, t', -, he, q, hq, w, -, rfl, hw, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨q, -, rfl⟩ := mem_conds.mp hq
      exact ⟨ha, ht, q, (mem_ext ha).mp hw, h⟩
    · rintro ⟨ha, ht, q, hq, h⟩
      exact ⟨⟨ha, ht⟩, a, ha, t, ht, rfl, _, codes_mem_conds.mpr hq.1, _,
        ZFSet.pair_mem_prod.mpr ⟨codes_mem_conds.mpr hr, ha⟩, rfl, (mem_ext ha).mpr hq, h⟩
  have hCM : C ∈ K ∩ PartitionForcing.Small V := ZFSet.mem_inter.mpr ⟨hCK, hered_subset
    (hered_prod fins_mem_hered E.small) (trans hK.elem.1 hCK) ZFSet.sep_subset⟩
  -- the points of `p` from the level of `N` on
  obtain ⟨L, hLp, hL, hcov⟩ := hp.toIsSystem.exists_chain hN
  have hpC : ZFSet.pair (points (N :: L)) t ∈ C := by
    refine hC.mpr ⟨points_mem_fins _, ht, p, ⟨hp, hr, hp.below_trace hN, fun b hb hn ↦ ?_⟩, hpt⟩
    have hNb : E.system.lev N ≤ E.system.lev b := by
      by_contra! hlt
      obtain ⟨_, _, _, _, hc, hs⟩ := hp.exists_mem_trace hN hb hlt
      exact hn _ hc (E.system.lev_eq hs).symm
    obtain ⟨d, hd, hs⟩ := hcov b hb hNb
    exact ⟨mem_points.mpr ⟨d, hd, hs.2⟩,
      fun c hc ↦ (E.system.lev_lt (mem_trace.mp hc).2).trans_le hNb⟩
  obtain ⟨t₀, ht₀, hle, h₀⟩ := exists_iterate_down hM (N :: L) hLp (fun c hc ↦ by
    refine ⟨hp.ok c (hL c hc), ?_⟩
    obtain rfl | hc := List.mem_cons.mp hc
    · exact hNK.ge
    · exact hNK ▸ Elt.Mem.subset ((List.pairwise_cons.mp hLp).1 c hc)) hCM ht hpC
  -- a condition of `S` in the submodel
  have hDM := down_mem_model hM hCM (N :: L).length
  obtain ⟨hAc, hAs, hAp⟩ := E.anti _ (hM.sub hDM) ∅ (hM.sub hM.empty_mem)
  obtain ⟨s₀, hs₀, hc₀⟩ := hAp t₀ ht₀ h₀
  have hs₀M := hM.subset_of_countable (hM.closed 10 _ hDM ∅ hM.empty_mem) hAc hs₀
  -- the required neighbourhoods
  let J := ZFSet.sep (fun j ↦ ∃ c ∈ p, E.system.lev N ≤ E.system.lev c ∧ E.system.inn N c ∧
    c.point = j) (aleph1In V)
  have hJ : J ∈ SymmetricSystems.fins V := by
    refine mem_fins.mpr ⟨ZFSet.sep_subset, (p.finite_toSet.image Elt.point).subset fun j hj ↦ ?_⟩
    obtain ⟨-, c, hc, -, -, he⟩ := ZFSet.mem_sep.mp hj
    exact ⟨c, hc, he⟩
  obtain ⟨b, hb, -, hbJ, s, hsM, hsS, hle', hbC⟩ := exists_points hM hJ N.point_mem
    (hNK ▸ hp.ok N hN) (fun j hj ↦ by
      obtain ⟨-, c, -, -, hi, rfl⟩ := ZFSet.mem_sep.mp hj
      exact hi) hCM _ hM.empty_mem (points_mem_fins (E := E) [])
    (fun y hy ↦ (ZFSet.notMem_empty y hy).elim) hs₀M (hAs s₀ hs₀).1 (hAs s₀ hs₀).2
  obtain ⟨hbf, -, q', hq', hqZ'⟩ := hC.mp hbC
  -- a condition in the submodel
  obtain ⟨_, hqK, hqP, w, hw, rfl, hqw, hqZ⟩ := hK.witness hK.conds (P := fun q ↦
      ∃ w ∈ ZFSet.prod E.conds (SymmetricSystems.fins V), w = ZFSet.pair (codes r) b ∧
        ZFSet.pair q w ∈ E.ext ∧ ZFSet.pair q s ∈ Z)
    (R := fun ρ ↦ ∃ w ∈ ρ 1, w = ZFSet.pair (ρ 2) (ρ 3) ∧ ZFSet.pair (ρ 0) w ∈ ρ 4 ∧
      ZFSet.pair (ρ 0) (ρ 5) ∈ ρ 6)
    (.bex 1 (.and (PureDelta0.isPair 3 4 0) (.and (PureDelta0.pair_mem 1 0 5)
      (PureDelta0.pair_mem 1 6 7))))
    [ZFSet.prod E.conds (SymmetricSystems.fins V), codes r, b, E.ext, s, Z]
    (by simp [hK.condsF, hrK, hMK hb, hK.ext, hMK hsM, hZ]) (fun _ _ ↦ Iff.rfl)
    ⟨_, codes_mem_conds.mpr hq'.1, _, ZFSet.pair_mem_prod.mpr ⟨codes_mem_conds.mpr hr, hbf⟩, rfl,
      (mem_ext hbf).mpr hq', hqZ'⟩
  obtain ⟨q, hq, rfl⟩ := mem_conds.mp hqP
  obtain ⟨-, -, hqr, hqn⟩ := (mem_ext hbf).mp hqw
  refine ⟨q, hq, hqK, s, hMK hsM, hsS, hqZ, ?_, ?_⟩
  · obtain ⟨c, hc, h₁, h₂⟩ := hc₀
    exact ⟨c, hc, h₁.trans hle', h₂.trans hle⟩
  · refine hp.exists_amalgam hN hq (fun x hx ↦ ?_) hqr.subset (fun x hx hn ↦ (hqn x hx hn).2)
      fun x hx hn c hc hl hi ↦ ?_
    · have := hK.mem_of_codes hqK hx
      rw [← hNK] at this
      exact this
    · exact hbJ _ (hqn x hx hn).1 _ (ZFSet.mem_sep.mpr ⟨c.point_mem, c, hc, hl, hi, rfl⟩)

end TopologyByExample.SymmetricSystems.Sys
