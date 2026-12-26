/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Names

/-!
# Free traces and one step for a name

Let `𝒯` be a compact set of traces such that no sequence of traces in the model converges to the
empty set. We show that each name for a set of traces which accumulates at the empty set has free
traces which are disjoint from a given finite set. If there were none, then the boxes `{β}` would
all be blocked, and the blocking sets of demands would give a convergent sequence of traces.

The free traces for a name in an elementary submodel `K` form a set in `K` which accumulates at the
empty set. If each such set of traces in `K` has a member with a certain property which is decided
by a box in `K`, then some condition in `K` forces that the name has a member with this property.

* `exists_free`: the existence of free traces;
* `Selects`: each set of traces in `K` which accumulates at the empty set has a member in one of
  the boxes of a given family;
* `Rich.exists_box`: one step for a name.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A B D E G K R R' S S' W a b h p q r s u v n x z β γ δ θ 𝒜 𝒟 𝒯 : ZFSet.{u}}

private theorem singleton_mem_fins (hβ : β ∈ aleph1In V) :
    ({β} : ZFSet.{u}) ∈ fins V (aleph1In V) := (mem_fin aleph1In_mem).mpr
  ⟨fun _ hy ↦ ZFSet.mem_singleton.mp hy ▸ hβ, (Set.finite_singleton β).subset
    fun _ hy ↦ ZFSet.mem_singleton.mp hy⟩

/-- Some trace has no element `β` for which the box `{β}` is blocked by demands whose nodes fit
`a`. -/
theorem Rich.exists_trace_not_late (hK : Rich V T A θ K) (hT : IsTree V T A)
    (hh : IsBound V T (Model.height V K) h) (h𝒯 : TraceSet V 𝒯) (hDV : 𝒟 ∈ V)
    (h𝒟 : IsName V T A 𝒯 𝒟 p) (hpK : p ∈ K) (hp : IsCond V T A p) (hE : E ∈ fins V ZFSet.omega)
    (hG : G ∈ fins V (aleph1In V)) (hDK : D ∈ K)
    (hD : ∀ q, q ∈ D ↔ ∃ β ∈ aleph1In V, ZFSet.pair q (ZFSet.pair {β} G) ∈ 𝒟)
    (ha : a ∈ Model.height V K) :
    ∃ z ∈ 𝒯, ∀ β ∈ aleph1In V, Late V T A 𝒟 p E G (Model.height V K) h a β → β ∉ z := by
  have hΩ := aleph1In_mem (M := V)
  have hF := fin_mem hΩ
  have hEV := TransitiveModel.trans (fin_mem omega_mem) hE
  have hGV := TransitiveModel.trans hF hG
  have hpV := hK.model.trans hpK
  have hδ := hK.model.height_mem
  have hδV := TransitiveModel.trans hΩ hδ
  obtain ⟨haK, haΩ⟩ := ZFSet.mem_inter.mp ha
  have hDc (q) (hq : q ∈ D) : IsCond V T A q := by
    obtain ⟨β, -, h⟩ := (hD q).mp hq
    exact (h𝒟.cond h).1
  obtain ⟨p', hp'K, hp', hpp, hap, hfr⟩ := hK.taller p hpK hp E hE a haK haΩ
  obtain ⟨q, -, hqD, hqp, hfq⟩ := hK.exists_step hT hh hDK hDc hp'K hp' hE
    (reach_of_dense hT (hK.model.trans hDK) hDc hp' hE fun r hr hrp ↦ by
      obtain ⟨s, hsr, h⟩ := h𝒟.near G hG r hr (hrp.trans hpp)
      exact ⟨s, (hD s).mpr h, hsr⟩)
  obtain ⟨γ, hγ, hqγ⟩ := (hD q).mp hqD
  have hlate := definable_late hT hDV hpV hEV hGV hδV hh.mem
  have haV := hK.model.trans haK
  -- boxes which contain traces avoiding the late ordinals
  let Q (S R : ZFSet.{u}) := ∀ R' ∈ fins V (aleph1In V), (∀ β ∈ R', Late V T A 𝒟 p E G
    (Model.height V K) h a β) → ∃ z ∈ 𝒯, S ⊆ z ∧ (∀ x ∈ R, x ∉ z) ∧ ∀ x ∈ R', x ∉ z
  have hT' := h𝒯.mem
  have hQ : Definable2 V Q := by tvdef [hlate]
  have hbase : Q {γ} ∅ := fun R' hR' hRl ↦ by
    obtain ⟨z, hz, h1, h2⟩ := h𝒟.exists_trace hT hE hqγ (hqp.trans hpp) hR' fun β hβ ↦ by
      obtain ⟨W, hW, hWb, hWf⟩ := hRl β hβ
      refine ⟨W, hW, hWb, fun b u hbu ↦ avoid_iff.mpr fun v n hn ↦ ?_⟩
      obtain ⟨hb, hu⟩ := ZFSet.pair_mem_prod.mp (hWb.sub hbu)
      obtain ⟨hv, hnω⟩ := pair_mem_dem hu hn
      have hnE := hWb.colour b u hbu v n hn
      exact hfq v hv ((hWf b hb u hu hbu v hv n hnω hn).mono hap) n hnE
        (hfr v hv n hnE (avoid_iff.mp (hWb.avoid b u hbu) v n hn))
    exact ⟨z, hz, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ h1,
      fun x hx ↦ (ZFSet.notMem_empty x hx).elim, h2⟩
  have h0 := empty_mem_fins (V := V) hΩ
  have hno {P : ZFSet.{u} → Prop} : ∀ x ∈ (∅ : ZFSet.{u}), P x :=
    fun x hx ↦ (ZFSet.notMem_empty x hx).elim
  obtain ⟨z, hz, hzs, hγz, -, hall⟩ := exists_branch hQ
    (fun S R S' R' h1 h2 h3 X hX hXl ↦ by
      obtain ⟨z, hz, h4, h5, h6⟩ := h1 X hX hXl
      exact ⟨z, hz, fun x hx ↦ h4 (h2 hx), fun x hx ↦ h5 x (h3 hx), h6⟩)
    (fun S R h1 x hx hxR ↦ by
      obtain ⟨z, -, h2, h3, -⟩ := h1 ∅ h0 hno
      exact h3 x hxR (h2 hx))
    (fun S _ R _ x _ h1 ↦ by
      by_contra! hc
      obtain ⟨h2, h3⟩ := hc
      simp only [Q, not_forall] at h2 h3
      obtain ⟨X, hX, hXl, h2⟩ := h2
      obtain ⟨Y, hY, hYl, h3⟩ := h3
      obtain ⟨z, hz, h4, h5, h6⟩ := h1 _ (union_mem_fins hΩ hX hY)
        fun β hβ ↦ (ZFSet.mem_union.mp hβ).elim (hXl β) (hYl β)
      by_cases hxz : x ∈ z
      · refine h2 ⟨z, hz, fun y hy ↦ ?_, h5, fun y hy ↦ h6 y (ZFSet.mem_union.mpr (.inl hy))⟩
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
        exacts [hxz, h4 hy]
      · refine h3 ⟨z, hz, h4, fun y hy ↦ ?_, fun y hy ↦ h6 y (ZFSet.mem_union.mpr (.inr hy))⟩
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
        exacts [hxz, h5 y hy])
    (singleton_mem_fins hγ) h0 hbase
  refine ⟨z, h𝒯.compact z hz hzs ⟨γ, hγz (ZFSet.mem_singleton.mpr rfl)⟩ fun S hS R hR h1 h2 ↦ ?_,
    fun β hβ hl hβz ↦ ?_⟩
  · obtain ⟨w, hw, h3, h4, -⟩ := hall S hS R hR h1 h2 ∅ h0 hno
    exact ⟨w, hw, h3, h4⟩
  · have hs := singleton_mem_fins hβ
    obtain ⟨w, -, h1, -, h2⟩ := hall {β} hs ∅ h0 (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hβz) hno
      {β} hs fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hl
    have hβs : β ∈ ({β} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    exact h2 β hβs (h1 hβs)

/-- **Free traces exist.** If no sequence of traces in the model converges to the empty set, then
each name for a set of traces accumulating at the empty set has free traces which are disjoint from
a given finite set. -/
theorem exists_free (hT : IsTree V T A) (hb : Bounded V T) (h𝒯 : TraceSet V 𝒯)
    (hv : ¬ Vanishing V 𝒯) (hDV : 𝒟 ∈ V) (h𝒟 : IsName V T A 𝒯 𝒟 p) (hp : IsCond V T A p)
    (hE : E ∈ fins V ZFSet.omega) (hG : G ∈ fins V (aleph1In V)) :
    ∃ z ∈ 𝒯, (∀ x ∈ G, x ∉ z) ∧ Free V T A 𝒟 p E z := by
  by_contra hno
  have hΩ := aleph1In_mem (M := V)
  have hA := hT.A_mem
  have hC := conds_mem hT.T_mem hA
  have hEV := TransitiveModel.trans (fin_mem omega_mem) hE
  have hGV := TransitiveModel.trans (fin_mem hΩ) hG
  have hpV : p ∈ V := TransitiveModel.trans hC ((mem_conds hA).mpr hp)
  have hbl (β) (hβ : β ∈ aleph1In V) : Blocked V T (sec V T A 𝒟 {β} G) p E := by
    by_contra h
    exact hno (h𝒟.exists_free_of_not_blocked hT h𝒯 hDV hp hE hβ hG h)
  have hDef : Definable1 V fun q ↦ ∃ β ∈ aleph1In V, ∃ S ∈ V, (∀ x ∈ V, x ∈ S ↔ x = β) ∧
      ZFSet.pair q (ZFSet.pair S G) ∈ 𝒟 := by tvdef
  have hD : ZFSet.sep (fun q ↦ ∃ β ∈ aleph1In V, ∃ S ∈ V, (∀ x ∈ V, x ∈ S ↔ x = β) ∧
      ZFSet.pair q (ZFSet.pair S G) ∈ 𝒟) (conds V T A) ∈ V := sep_mem_of_definable hDef hC
  have hDm (q) : q ∈ ZFSet.sep (fun q ↦ ∃ β ∈ aleph1In V, ∃ S ∈ V, (∀ x ∈ V, x ∈ S ↔ x = β) ∧
      ZFSet.pair q (ZFSet.pair S G) ∈ 𝒟) (conds V T A) ↔
        ∃ β ∈ aleph1In V, ZFSet.pair q (ZFSet.pair {β} G) ∈ 𝒟 := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, β, hβ, S, hS, h1, h2⟩
      have : S = {β} := by
        ext x
        rw [ZFSet.mem_singleton]
        exact ⟨fun hx ↦ (h1 x (TransitiveModel.trans hS hx)).mp hx,
          by rintro rfl; exact (h1 _ (TransitiveModel.trans hΩ hβ)).mpr rfl⟩
      exact ⟨β, hβ, this ▸ h2⟩
    · rintro ⟨β, hβ, h⟩
      exact ⟨(mem_conds hA).mpr (h𝒟.cond h).1, β, hβ, _,
        singleton_mem (TransitiveModel.trans hΩ hβ), fun _ _ ↦ ZFSet.mem_singleton, h⟩
  obtain ⟨M, hM, hMK⟩ := exists_rich hT
  obtain ⟨θ, K, hK, hl⟩ := TreePoset.exists_model_list (V := V) [M, p, _] (by
    simpa using ⟨hM, hpV, hD⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hMK', hpK, hDK⟩ := hl
  have hR := hMK θ K hK hMK'
  obtain ⟨h, hh⟩ := hR.exists_bound hb
  have hδ := hK.height_mem
  have hδV := TransitiveModel.trans hΩ hδ
  have hδ0 : ZFSet.omega ∈ Model.height V K :=
    ZFSet.mem_inter.mpr ⟨hK.omega_mem hR.aleph1, omega_mem_aleph1In⟩
  -- a cofinal sequence in the height
  obtain ⟨f, hf, hff, -, hfm, hfc⟩ := exists_deciding_sequence (V := V) (P := Model.height V K)
    (L := fun x y ↦ y ⊆ x) hδV (DefinablePred.subset' (.var 1) (.var 0)) (fun _ _ _ h ↦ h)
    (fun _ _ _ _ _ _ h1 h2 _ h ↦ h1 (h2 h)) hδV (isCountableIn_of_mem_aleph1In hδ)
    (S := fun x y ↦ x ⊆ y) (DefinablePred.subset' (.var 0) (.var 1)) hδ0
  have hfδ (j : ℕ) : apply f (zfNat j) ∈ Model.height V K :=
    apply_mem_codomain hff (zfNat_mem_omega j)
  have hcof (a) (ha : a ∈ Model.height V K) : ∃ m : ℕ, ∀ j ≥ m, a ⊆ apply f (zfNat j) := by
    obtain ⟨m, h | h⟩ := hfc a ha
    · exact ⟨m, fun j hj x hx ↦ hfm m j hj (h hx)⟩
    · obtain ⟨b, hb, hab⟩ := exists_bound_height hR (Set.toFinite {a, apply f (zfNat m)}) (by
        rintro x (rfl | rfl)
        exacts [ha, hfδ m])
      exact (h b hb (hab _ (.inr rfl)) (hab a (.inl rfl))).elim
  have hlate := definable_late hT hDV hpV hEV hGV hδV hh.mem
  have h𝒯m := h𝒯.mem
  obtain ⟨s, hs, hsf, hsQ⟩ := exists_selector_of_definable (omega_mem (M := V)) h𝒯m
    (P := fun j z ↦ ∃ a ∈ Model.height V K, ZFSet.pair j a ∈ f ∧ ∀ β ∈ aleph1In V,
      Late V T A 𝒟 p E G (Model.height V K) h a β → β ∉ z) (by tvdef [hlate]) fun j hj ↦ by
    have ha := apply_mem_codomain hff hj
    obtain ⟨z, hz, h1⟩ := hR.exists_trace_not_late hT hh h𝒯 hDV h𝒟 hpK hp hE hG hDK hDm ha
    exact ⟨z, hz, _, ha, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hj), h1⟩
  refine hv ⟨s, hs, hsf, fun β hβ ↦ ?_⟩
  obtain ⟨a, ha, hal⟩ := hR.exists_late hT hh (hbl β hβ)
  obtain ⟨m, hm⟩ := hcof a ha
  refine ⟨m, fun j hj ↦ ?_⟩
  obtain ⟨a', -, hja, h1⟩ := hsQ _ (zfNat_mem_omega j)
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hja
  exact h1 β hβ (hal.mono (hm j hj))

/-! ### One step for a name -/

/-- The set `𝒜` of traces accumulates at the empty set. -/
def Accumulates (V : Set ZFSet.{u}) [TransitiveModel V] (𝒜 : ZFSet.{u}) : Prop :=
  ∀ G ∈ fins V (aleph1In V), ∃ z ∈ 𝒜, ∀ x ∈ G, x ∉ z

/-- Each set of traces in `K` which accumulates at the empty set has a member in some box of the
family `B`. -/
def Selects (V : Set ZFSet.{u}) [TransitiveModel V] (𝒯 K B : ZFSet.{u}) : Prop :=
  ∀ 𝒜 ∈ K, 𝒜 ⊆ 𝒯 → Accumulates V 𝒜 → ∃ z ∈ 𝒜, ∃ S ∈ fins V (aleph1In V),
    ∃ R ∈ fins V (aleph1In V), S ∈ K ∧ R ∈ K ∧ ZFSet.pair S R ∈ B ∧ S ⊆ z ∧ ∀ x ∈ R, x ∉ z

variable (V T A) in
/-- The further closure properties of an elementary submodel which are used for names. -/
structure NameRich (θ K : ZFSet.{u}) : Prop where
  /-- The submodel has the closure properties for the poset. -/
  rich : Rich V T A θ K
  /-- The set of conditions is in the submodel. -/
  conds_mem : conds V T A ∈ K
  /-- The sets of free traces are in the submodel. -/
  free : ∀ 𝒯 ∈ K, TraceSet V 𝒯 → ∀ 𝒟 ∈ K, ∀ p ∈ K, IsName V T A 𝒯 𝒟 p → IsCond V T A p →
    ∀ E ∈ fins V ZFSet.omega, ∃ 𝒜 ∈ K, ∀ z, z ∈ 𝒜 ↔ z ∈ 𝒯 ∧ Free V T A 𝒟 p E z

/-- The elementary submodels which contain a certain set have these closure properties. -/
theorem exists_nameRich (hT : IsTree V T A) :
    ∃ M ∈ V, ∀ θ K, Model V θ K → M ∈ K → NameRich V T A θ K := by
  have hA := hT.A_mem
  have hΩ := aleph1In_mem (M := V)
  have hC := conds_mem hT.T_mem hA
  have hFω := fin_mem (V := V) omega_mem
  have hF := fin_mem hΩ
  have hDm := dem_mem (V := V)
  have hPP := powersetIn_mem (powersetIn_mem hΩ)
  have hN := powersetIn_mem (prod_mem hC (prod_mem hF hF))
  have hav := definable_avoid hT.T_mem
  let R (x 𝒜 : ZFSet.{u}) := ∃ 𝒯 ∈ V, ∃ 𝒟 ∈ V, ∃ p ∈ V, ∃ E ∈ V,
    x = ZFSet.pair (ZFSet.pair 𝒯 𝒟) (ZFSet.pair p E) ∧ ∀ z ∈ V, z ∈ 𝒜 ↔ z ∈ 𝒯 ∧
      ∀ S ∈ fins V (aleph1In V), ∀ R ∈ fins V (aleph1In V), S ⊆ z → (∀ x ∈ R, x ∉ z) →
        ∃ a ∈ aleph1In V, ∀ u ∈ Dem V, (∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
          ZFSet.pair v n ∈ u → v ∉ a ∧ n ∈ E) → Avoid T (col p) u → ∃ q ∈ conds V T A,
            ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 ∧ Str q p ∧ hgt q ⊆ a ∧ Avoid T (col q) u
  have hR : Definable2 V R := by tvdef [defTerm_col, defTerm_hgt, definable_str, hav]
  let X := ZFSet.prod (ZFSet.prod (powersetIn V (powersetIn V (aleph1In V))) (powersetIn V
    (ZFSet.prod (conds V T A) (ZFSet.prod (fins V (aleph1In V)) (fins V (aleph1In V))))))
      (ZFSet.prod (conds V T A) (fins V ZFSet.omega))
  have hX : X ∈ V := prod_mem (prod_mem hPP hN) (prod_mem hC hFω)
  obtain ⟨M, hM, hMK⟩ := exists_rich hT
  refine ⟨ZFSet.pair (ZFSet.pair M (conds V T A)) (ZFSet.pair (powersetIn V (powersetIn V
    (aleph1In V))) (ZFSet.pairSep R X (powersetIn V (powersetIn V (aleph1In V))))),
      pair_mem (pair_mem hM hC) (pair_mem hPP (pairSep_mem hR hX hPP)), fun θ K hK hx ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hK.unpair hx
  obtain ⟨hMK', hCK⟩ := hK.unpair h1
  obtain ⟨hPK, hRK⟩ := hK.unpair h2
  have hr := hMK θ K hK hMK'
  refine ⟨hr, hCK, fun 𝒯 h𝒯K h𝒯 𝒟 h𝒟K p hpK h𝒟 hp E hE ↦ ?_⟩
  have hEK := hr.fin_omega_mem hE
  have hpC := (mem_conds hA).mpr hp
  have h𝒯P : 𝒯 ∈ powersetIn V (powersetIn V (aleph1In V)) :=
    (mem_powersetIn (powersetIn_mem hΩ)).mpr ⟨h𝒯.mem, fun z hz ↦
      (mem_powersetIn hΩ).mpr ⟨TransitiveModel.trans h𝒯.mem hz, h𝒯.sub z hz⟩⟩
  have h𝒟P : 𝒟 ∈ powersetIn V (ZFSet.prod (conds V T A) (ZFSet.prod (fins V (aleph1In V))
      (fins V (aleph1In V)))) := (mem_powersetIn (prod_mem hC (prod_mem hF hF))).mpr
    ⟨hK.trans h𝒟K, fun x hx ↦ by
      obtain ⟨q, S, R, rfl⟩ := h𝒟.eq x hx
      obtain ⟨h1, h2, h3⟩ := h𝒟.cond hx
      exact ZFSet.pair_mem_prod.mpr ⟨(mem_conds hA).mpr h1, ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩⟩⟩
  have h𝒯V := h𝒯.mem
  have h𝒟V := hK.trans h𝒟K
  have hpV := hK.trans hpK
  have hEV := hK.trans hEK
  let P (z : ZFSet.{u}) := ∀ S ∈ fins V (aleph1In V), ∀ R ∈ fins V (aleph1In V), S ⊆ z →
    (∀ x ∈ R, x ∉ z) → ∃ a ∈ aleph1In V, ∀ u ∈ Dem V, (∀ v ∈ aleph1In V,
      ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → v ∉ a ∧ n ∈ E) → Avoid T (col p) u →
        ∃ q ∈ conds V T A, ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 ∧ Str q p ∧ hgt q ⊆ a ∧
          Avoid T (col q) u
  have hP : Definable1 V P := by tvdef [defTerm_col, defTerm_hgt, definable_str, hav]
  have hfree (z : ZFSet.{u}) : P z ↔ Free V T A 𝒟 p E z := by
    simp only [P, Free, Reach, ReachAt, sec, ZFSet.mem_sep, and_assoc]
  have h0 := sep_mem_of_definable hP h𝒯V
  obtain ⟨𝒜, h𝒜K, h𝒜, 𝒯', -, 𝒟', -, p', -, E', -, he, h⟩ := hK.pick_rel hPK hRK
    (hK.pair (hK.pair h𝒯K h𝒟K) (hK.pair hpK hEK)) (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h𝒯P, h𝒟P⟩, ZFSet.pair_mem_prod.mpr ⟨hpC, hE⟩⟩)
    ⟨ZFSet.sep P 𝒯, (mem_powersetIn (powersetIn_mem hΩ)).mpr ⟨h0, fun z hz ↦
      ((mem_powersetIn (powersetIn_mem hΩ)).mp h𝒯P).2 (ZFSet.mem_sep.mp hz).1⟩, 𝒯, h𝒯V, 𝒟, h𝒟V,
        p, hpV, E, hEV, rfl, fun z _ ↦ ZFSet.mem_sep⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  refine ⟨𝒜, h𝒜K, fun z ↦ ?_⟩
  constructor
  · intro hz
    obtain ⟨h3, h4⟩ := (h z (TransitiveModel.trans (hK.trans h𝒜K) hz)).mp hz
    exact ⟨h3, (hfree z).mp h4⟩
  · rintro ⟨h3, h4⟩
    exact (h z (TransitiveModel.trans h𝒯V h3)).mpr ⟨h3, (hfree z).mpr h4⟩

/-- **One step for a name.** Some stronger condition in the submodel forces that the name meets a
box of the family, and keeps finitely many colours free at the nodes which fit. -/
theorem NameRich.exists_box (hK : NameRich V T A θ K) (hT : IsTree V T A) (hb : Bounded V T)
    (hh : IsBound V T (Model.height V K) h) (h𝒯K : 𝒯 ∈ K) (h𝒯 : TraceSet V 𝒯)
    (hv : ¬ Vanishing V 𝒯) (hB : Selects V 𝒯 K B) (h𝒟K : 𝒟 ∈ K) (h𝒟 : IsName V T A 𝒯 𝒟 p)
    (hpK : p ∈ K) (hp : IsCond V T A p) (hE : E ∈ fins V ZFSet.omega) :
    ∃ S R, ZFSet.pair S R ∈ B ∧ S ∈ K ∧ R ∈ K ∧ ∃ q ∈ K, ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 ∧
      Str q p ∧ KeepsFree V T (Model.height V K) h E p q := by
  have hm := hK.rich.model
  obtain ⟨𝒜, h𝒜K, h𝒜⟩ := hK.free 𝒯 h𝒯K h𝒯 𝒟 h𝒟K p hpK h𝒟 hp E hE
  obtain ⟨z, hz, S, hS, R, hR, hSK, hRK, hSR, h1, h2⟩ := hB 𝒜 h𝒜K (fun z hz ↦ ((h𝒜 z).mp hz).1)
    fun G hG ↦ by
      obtain ⟨z, hz, h1, h2⟩ := exists_free hT hb h𝒯 hv (hm.trans h𝒟K) h𝒟 hp hE hG
      exact ⟨z, (h𝒜 z).mpr ⟨hz, h2⟩, h1⟩
  have hsK : sec V T A 𝒟 S R ∈ K := hm.sep hK.conds_mem (.pair_mem 0 1 2) [ZFSet.pair S R, 𝒟]
    (by simpa using ⟨hm.pair hSK hRK, h𝒟K⟩) fun _ _ ↦ Iff.rfl
  obtain ⟨q, hqK, hq, hqp, hf⟩ := hK.rich.exists_step hT hh hsK
    (fun q hq ↦ isCond_of_mem_sec hT.A_mem hq) hpK hp hE (((h𝒜 z).mp hz).2 S hS R hR h1 h2)
  exact ⟨S, R, hSR, hSK, hRK, q, hqK, (h𝒟.mem_sec hT.A_mem).mp hq, hqp, hf⟩

end TopologyByExample.Forcing.SealingTree
