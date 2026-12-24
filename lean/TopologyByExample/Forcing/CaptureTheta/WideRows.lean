/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.WideIter
public import TopologyByExample.Forcing.CaptureTheta.DirectLimit
public import TopologyByExample.Forcing.CaptureTheta.NiceName
public import TopologyByExample.Forcing.CaptureIteration.Row

/-!
# Comparison rows for `L`, `S`, and `C_l ↾ B` inside wide `CaptureIteration.Plan`

We construct the generic `C.Law`-row builder for `CaptureTheta.iter_pushLaw`,
plus the concrete Case 1 Souslin-tree coordinate row (`iter_pushTree`) and the
forcing-equivalence between a wide `ω₂`-length `C.Iter` and its induced
`CaptureTheta.DirectSystem`:

1. `law_of_test_row`: turns any definable reflexive, transitive, monotonic,
   meet-closed relation `T u e e'` (`u ∈ C.pool j`, `e, e' ∈ entries M.carrier true`)
   into an internal row `y ∈ C.rows` satisfying `C.Law` at `j`.
2. `treeTest`, `treeTest_def`, `iter_pushTree`: adds a Case 1 Souslin-tree
   coordinate indexed by `aleph1In M.carrier`, with `meet` witnessed trivially
   by `ζ := ∅`.
3. `iter_pushRow`: re-exports `CaptureIteration.Row` for Laver-fan (`L`) steps.
4. `directSystemOfIter_support_bound`: for `δ = aleph2In M.carrier`, every
   condition `p ∈ I.poset.P` lies in `C.pool γ` for some `γ ∈ δ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {f δ j : ZFSet.{u}}

/-! ### 1. Generic row builder satisfying `C.Law` -/

/-- The ambient set of comparison rows for a wide `CaptureIteration.Plan`. -/
def wideRows (C : Plan M.carrier true) : ZFSet.{u} :=
  powersetIn M.carrier
    (ZFSet.prod C.reservoir
      (ZFSet.prod (CaptureIteration.entries M.carrier true)
        (CaptureIteration.entries M.carrier true)))

/-- The row of triples `(u, (e, e'))` satisfying a test relation `T`. -/
def rowOfTest (C : Plan M.carrier true) (j : ZFSet.{u})
    (T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ u ∈ C.pool j, ∃ e ∈ CaptureIteration.entries M.carrier true,
    ∃ e' ∈ CaptureIteration.entries M.carrier true, z = ZFSet.pair u (ZFSet.pair e e') ∧ T u e e')
    (ZFSet.prod (C.pool j)
      (ZFSet.prod (CaptureIteration.entries M.carrier true)
        (CaptureIteration.entries M.carrier true)))

/-- Membership characterization for `rowOfTest`. -/
theorem mem_rowOfTest {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {u e e' : ZFSet.{u}} :
    ZFSet.pair u (ZFSet.pair e e') ∈ rowOfTest C j T ↔
      u ∈ C.pool j ∧ e ∈ CaptureIteration.entries M.carrier true ∧
      e' ∈ CaptureIteration.entries M.carrier true ∧ T u e e' := by
  rw [rowOfTest, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, u₁, hu₁, e₁, he₁, e₂, he₂, heq, hT⟩
    obtain ⟨rfl, heq₂⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq₂
    exact ⟨hu₁, he₁, he₂, hT⟩
  · rintro ⟨hu, he, he', hT⟩
    refine ⟨?_, u, hu, e, he, e', he', rfl, hT⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩

/-- Helper: `rowOfTest` belongs to `M.carrier` when `T` is definable. -/
theorem rowOfTest_mem (J : C.Iter f j)
    {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT_def : Definable3 M.carrier T) :
    rowOfTest C j T ∈ M.carrier := by
  have hPm := C.pool_mem J.mem
  have hEm := entries_mem (V := M.carrier) true
  have htr := prod_mem hPm (prod_mem hEm hEm)
  exact sep_mem_of_definable (by zfdef [hT_def]) htr

/-- Helper: `rowOfTest` sits inside `wideRows C`. -/
theorem rowOfTest_mem_rows (J : C.Iter f j)
    {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT_def : Definable3 M.carrier T) :
    rowOfTest C j T ∈ wideRows C := by
  have hEm := entries_mem (V := M.carrier) true
  refine (mem_powersetIn (prod_mem C.reservoir_mem (prod_mem hEm hEm))).mpr
    ⟨rowOfTest_mem J hT_def, ?_⟩
  intro z hz
  obtain ⟨u, hu, e, he, e', he', rfl, -⟩ := (ZFSet.mem_sep.mp hz).2
  exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hu).1, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩

/-- Any definable reflexive, transitive, monotonic, meet-closed test relation `T`
yields a valid `C.Law` row at `j`. -/
theorem law_of_test_row (J : C.Iter f j)
    {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hrefl : ∀ u ∈ C.pool j, ∀ e ∈ CaptureIteration.entries M.carrier true, T u e e)
    (htrans : ∀ u ∈ C.pool j, ∀ e ∈ CaptureIteration.entries M.carrier true,
      ∀ e' ∈ CaptureIteration.entries M.carrier true,
      ∀ e'' ∈ CaptureIteration.entries M.carrier true,
      T u e e' → T u e' e'' → T u e e'')
    (hmono : ∀ u ∈ C.pool j, ∀ v ∈ C.pool j, Extends f u v →
      ∀ e ∈ CaptureIteration.entries M.carrier true,
      ∀ e' ∈ CaptureIteration.entries M.carrier true,
      T v e e' → T u e e')
    (hmeet : ∀ n ∈ C.indices, ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ∃ ζ ∈ aleph1In M.carrier, ∀ u ∈ C.pool j,
        T u (ZFSet.pair n ζ) (ZFSet.pair n ξ) ∧
        T u (ZFSet.pair n ζ) (ZFSet.pair n η)) :
    C.Law (insert (ZFSet.pair j (rowOfTest C j T)) (restrict f j)) j := by
  have heq : apply (insert (ZFSet.pair j (rowOfTest C j T)) (restrict f j)) j =
      rowOfTest C j T := apply_insert_restrict_self J
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro u e hu he
    change ZFSet.pair u (ZFSet.pair e e) ∈ apply _ j
    rw [heq, mem_rowOfTest]
    exact ⟨mem_pool.mpr hu, he, he, hrefl u (mem_pool.mpr hu) e he⟩
  · intro u e e' e'' hu he he' he'' h1 h2
    change ZFSet.pair u (ZFSet.pair e e'') ∈ apply _ j
    change ZFSet.pair u (ZFSet.pair e e') ∈ apply _ j at h1
    change ZFSet.pair u (ZFSet.pair e' e'') ∈ apply _ j at h2
    rw [heq, mem_rowOfTest] at h1 h2 ⊢
    exact ⟨mem_pool.mpr hu, he, he'',
      htrans u (mem_pool.mpr hu) e he e' he' e'' he'' h1.2.2.2 h2.2.2.2⟩
  · intro u v e e' hu hv huv he he' h1
    change ZFSet.pair u (ZFSet.pair e e') ∈ apply _ j
    change ZFSet.pair v (ZFSet.pair e e') ∈ apply _ j at h1
    rw [heq, mem_rowOfTest] at h1 ⊢
    have huv' : Extends f u v :=
      (extends_congr fun k hk ↦ (apply_insert_restrict_lt J (hv.bound hk)).symm).mpr huv
    exact ⟨mem_pool.mpr hu, he, he',
      hmono u (mem_pool.mpr hu) v (mem_pool.mpr hv) huv' e he e' he' h1.2.2.2⟩
  · intro n ξ η hn hξ hη
    obtain ⟨ζ, hζ, h⟩ := hmeet n hn ξ hξ η hη
    refine ⟨ζ, hζ, fun u hu ↦ ?_⟩
    have h1 : ZFSet.pair n ζ ∈ CaptureIteration.entries M.carrier true := mem_entries.mpr ⟨hn, hζ⟩
    have h2 : ZFSet.pair n ξ ∈ CaptureIteration.entries M.carrier true := mem_entries.mpr ⟨hn, hξ⟩
    have h3 : ZFSet.pair n η ∈ CaptureIteration.entries M.carrier true := mem_entries.mpr ⟨hn, hη⟩
    constructor
    · change ZFSet.pair u (ZFSet.pair (ZFSet.pair n ζ) (ZFSet.pair n ξ)) ∈ apply _ j
      rw [heq, mem_rowOfTest]; exact ⟨hu, h1, h2, (h u hu).1⟩
    · change ZFSet.pair u (ZFSet.pair (ZFSet.pair n ζ) (ZFSet.pair n η)) ∈ apply _ j
      rw [heq, mem_rowOfTest]; exact ⟨hu, h1, h3, (h u hu).2⟩

/-! ### 2. Case 1 Souslin-tree coordinate row -/

/-- Test relation for a Case 1 Souslin-tree coordinate: `u` forces `μ a' ⊆ μ a`
where `e = (a, ξ)` and `e' = (a', η)`. -/
def treeTest (P : ForcingPoset M.carrier) (μ : ZFSet.{u})
    (u e e' : ZFSet.{u}) : Prop :=
  u ∈ P.P ∧ ∃ a b, e = ZFSet.pair a b ∧ ∃ a' b', e' = ZFSet.pair a' b' ∧
    ∀ G, IsGeneric P G → u ∈ G →
      apply (val G μ) a' ⊆ apply (val G μ) a

/-- Uniform formula expressing `apply (ρ 2) (ρ 1) ⊆ apply (ρ 2) (ρ 0)`. -/
private theorem uniform_apply_sub :
    ∃ φ : ZFFormula, ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ V) →
      (Realize V φ ρ ↔ apply (ρ 2) (ρ 1) ⊆ apply (ρ 2) (ρ 0)) := by
  have hmem_app : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (x f i : ZFSet.{u}),
      f ∈ V → i ∈ V → x ∈ V →
      (x ∈ apply f i ↔ ∃ b ∈ V, ZFSet.pair i b ∈ f ∧ x ∈ b) :=
    fun V _ x f i hf _ _ ↦ by
      rw [apply, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, hb, hx⟩ ↦ ⟨b, trans (ran_mem hf) (ZFSet.mem_sep.mp hb).1,
          (ZFSet.mem_sep.mp hb).2, hx⟩,
        fun ⟨b, _, hb, hx⟩ ↦ ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨i, hb⟩, hb⟩, hx⟩⟩
  let φ : ZFFormula :=
    .all (.imp
      (.ex (.and (.ex (.and (ZFFormula.isPair 4 1 0) (.mem 0 5))) (.mem 1 0)))
      (.ex (.and (.ex (.and (ZFFormula.isPair 3 1 0) (.mem 0 5))) (.mem 1 0))))
  refine ⟨φ, fun V _ ρ hρ ↦ ?_⟩
  have hVtr : IsTransitiveClass V := fun _ _ hx hy ↦ trans hx hy
  have hiff : ∀ (i x : ZFSet.{u}), i ∈ V → x ∈ V →
      ((∃ b ∈ V, (∃ pr ∈ V, pr = ZFSet.pair i b ∧ pr ∈ ρ 2) ∧ x ∈ b) ↔
        x ∈ apply (ρ 2) i) := fun i x hi hx ↦ by
    rw [hmem_app V x (ρ 2) i (hρ 2) hi hx]
    refine exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr_left fun _ ↦ ?_
    exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
      fun hm ↦ ⟨ZFSet.pair i b, pair_mem hi hb, rfl, hm⟩⟩
  have hreal : Realize V φ ρ ↔ ∀ x ∈ V,
      (∃ b ∈ V, (∃ pr ∈ V, pr = ZFSet.pair (ρ 1) b ∧ pr ∈ ρ 2) ∧ x ∈ b) →
      (∃ b ∈ V, (∃ pr ∈ V, pr = ZFSet.pair (ρ 0) b ∧ pr ∈ ρ 2) ∧ x ∈ b) := by
    simp only [φ, realize_all, realize_imp, realize_ex, realize_and, realize_mem]
    refine forall₂_congr fun x _ ↦ imp_congr ?_ ?_ <;>
      refine exists_congr fun b ↦ and_congr_right fun _ ↦
        and_congr (exists_congr fun pr ↦ and_congr_right fun hpr ↦
          and_congr_left fun _ ↦ ZFFormula.realize_isPair hVtr hpr) Iff.rfl
  rw [hreal]
  constructor
  · intro h x hx
    have hxV := trans (apply_mem (hρ 2) (hρ 1)) hx
    exact (hiff (ρ 0) x (hρ 0) hxV).mp (h x hxV ((hiff (ρ 1) x (hρ 1) hxV).mpr hx))
  · intro h x hxV hx
    exact (hiff (ρ 0) x (hρ 0) hxV).mpr (h ((hiff (ρ 1) x (hρ 1) hxV).mp hx))

/-- `treeTest` is definable in `M.carrier` via the forcing relation. -/
theorem treeTest_def (P : ForcingPoset M.carrier) {μ : ZFSet.{u}} (hμ : Name P μ) :
    Definable3 M.carrier (treeTest P μ) := by
  obtain ⟨φ, hφ⟩ := uniform_apply_sub.{u}
  have hdef_chk := definable2_check (M := M.carrier) P.one_mem
  have hdef_f := definable3_forces_two P φ 1 (fun _ ↦ μ) (fun _ ↦ hμ.mem)
  have hPm := P.P_mem
  have h_eq : ∀ u e e', e ∈ M.carrier → e' ∈ M.carrier →
      ((u ∈ P.P ∧ ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, e = ZFSet.pair a b ∧
      ∃ a' ∈ M.carrier, ∃ b' ∈ M.carrier, e' = ZFSet.pair a' b' ∧
      ∃ ca ∈ M.carrier, ca = check P.one a ∧
      ∃ ca' ∈ M.carrier, ca' = check P.one a' ∧
      Forces P φ u (fun i ↦ if i = 0 then ca else if i = 1 then ca'
        else if i < 1 + 2 then μ else ∅)) ↔ treeTest P μ u e e') := by
    intro u e e' hem hem'
    have hmem_pair : ∀ {x y : ZFSet.{u}}, ZFSet.pair x y ∈ M.carrier →
        x ∈ M.carrier ∧ y ∈ M.carrier := fun hp ↦
      ⟨trans (trans hp (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
       trans (trans hp (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))⟩
    constructor
    · rintro ⟨hu, a, ham, b, _, rfl, a', ham', b', _, rfl, ca, _, hca, ca', _, hca', hf⟩
      subst hca; subst hca'
      refine ⟨hu, a, b, rfl, a', b', rfl, fun G hG huG ↦ ?_⟩
      let ρ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check P.one a
        else if i = 1 then check P.one a' else if i < 1 + 2 then μ else ∅
      have hρm : ∀ i, ρ i ∈ M.carrier := fun
        | 0 => check_mem P.one_mem ham
        | 1 => check_mem P.one_mem ham'
        | 2 => hμ.mem
        | _ + 3 => empty_mem M.carrier
      have hρN : ∀ i, IsName P.P (ρ i) := fun
        | 0 => isName_check P.one_mem_P a
        | 1 => isName_check P.one_mem_P a'
        | 2 => hμ.isName
        | _ + 3 => isName_empty P.P
      have htr := (forces_iff_forall_generic M P φ hu hρm hρN).mp hf G hG huG
      have hval := (hφ (M.extend P hG).carrier (val G ∘ ρ)
        fun i ↦ ⟨ρ i, hρm i, hρN i, rfl⟩).mp htr
      have h0 : ρ 0 = check P.one a := by simp [ρ]
      have h1 : ρ 1 = check P.one a' := by simp [ρ]
      have h2 : ρ 2 = μ := by simp [ρ]
      simp only [Function.comp_apply, h0, h1, h2, val_check hG.one_mem] at hval
      exact hval
    · rintro ⟨hu, a, b, rfl, a', b', rfl, hall⟩
      obtain ⟨ham, hbm⟩ := hmem_pair hem
      obtain ⟨ham', hbm'⟩ := hmem_pair hem'
      let ρ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check P.one a
        else if i = 1 then check P.one a' else if i < 1 + 2 then μ else ∅
      have hρm : ∀ i, ρ i ∈ M.carrier := fun
        | 0 => check_mem P.one_mem ham
        | 1 => check_mem P.one_mem ham'
        | 2 => hμ.mem
        | _ + 3 => empty_mem M.carrier
      have hρN : ∀ i, IsName P.P (ρ i) := fun
        | 0 => isName_check P.one_mem_P a
        | 1 => isName_check P.one_mem_P a'
        | 2 => hμ.isName
        | _ + 3 => isName_empty P.P
      refine ⟨hu, a, ham, b, hbm, rfl, a', ham', b', hbm', rfl,
        check P.one a, check_mem P.one_mem ham, rfl,
        check P.one a', check_mem P.one_mem ham', rfl, ?_⟩
      refine (forces_iff_forall_generic M P φ hu hρm hρN).mpr fun G hG huG ↦ ?_
      refine (hφ (M.extend P hG).carrier (val G ∘ ρ)
        fun i ↦ ⟨ρ i, hρm i, hρN i, rfl⟩).mpr ?_
      have h0 : ρ 0 = check P.one a := by simp [ρ]
      have h1 : ρ 1 = check P.one a' := by simp [ρ]
      have h2 : ρ 2 = μ := by simp [ρ]
      simp only [Function.comp_apply, h0, h1, h2, val_check hG.one_mem]
      exact hall G hG huG
  have hdef : Definable3 M.carrier fun u e e' ↦
      u ∈ P.P ∧ ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, e = ZFSet.pair a b ∧
      ∃ a' ∈ M.carrier, ∃ b' ∈ M.carrier, e' = ZFSet.pair a' b' ∧
      ∃ ca ∈ M.carrier, ca = check P.one a ∧
      ∃ ca' ∈ M.carrier, ca' = check P.one a' ∧
      Forces P φ u (fun i ↦ if i = 0 then ca else if i = 1 then ca'
        else if i < 1 + 2 then μ else ∅) := by
    zfdef [hdef_chk, hdef_f]
  exact hdef.of_iff fun ρ hρ ↦ h_eq (ρ 0) (ρ 1) (ρ 2) (hρ 1) (hρ 2)

/-- Extend `J : C.Iter f j` by a Case 1 Souslin-tree coordinate given any
internal name `μ` covering the tree's nodes by `aleph1In M.carrier`. -/
theorem iter_pushTree (J : C.Iter f j) (hj : j ∈ C.κ)
    {μ : ZFSet.{u}} (hμ : Name J.poset μ) :
    ∃ y ∈ wideRows C,
      C.Iter (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
      ∀ u ∈ C.pool j, ∀ e ∈ CaptureIteration.entries M.carrier true,
        ∀ e' ∈ CaptureIteration.entries M.carrier true,
        Test (insert (ZFSet.pair j y) (restrict f j)) j u e e' ↔
          treeTest J.poset μ u e e' := by
  have hT_def := treeTest_def J.poset hμ
  let y := rowOfTest C j (treeTest J.poset μ)
  have hlaw : C.Law (insert (ZFSet.pair j y) (restrict f j)) j :=
    law_of_test_row J
      (fun u hu e he ↦ by
        obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp he
        exact ⟨hu, a, b, rfl, a, b, rfl, fun _ _ _ _ hx ↦ hx⟩)
      (fun u _ _ _ _ _ _ _ h1 h2 ↦ by
        obtain ⟨hu, a, b, rfl, a', b', rfl, hh1⟩ := h1
        obtain ⟨-, a₁, b₁, heq, a'', b'', rfl, hh2⟩ := h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact ⟨hu, a, b, rfl, a'', b'', rfl,
          fun G hG huG x hx ↦ hh1 G hG huG (hh2 G hG huG hx)⟩)
      (fun u hu v hv huv _ _ _ _ h1 ↦ by
        obtain ⟨-, a, b, rfl, a', b', rfl, hh⟩ := h1
        have hle : J.poset.Le u v :=
          CaptureIteration.Plan.mem_rel.mpr ⟨mem_pool.mp hu, mem_pool.mp hv, huv⟩
        exact ⟨hu, a, b, rfl, a', b', rfl,
          fun G hG huG ↦ hh G hG (hG.upward huG hv hle)⟩)
      (fun n _ ξ _ η _ ↦ ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun u hu ↦
        ⟨⟨hu, n, ∅, rfl, n, ξ, rfl, fun _ _ _ _ hx ↦ hx⟩,
         ⟨hu, n, ∅, rfl, n, η, rfl, fun _ _ _ _ hx ↦ hx⟩⟩⟩)
  exact ⟨y, rowOfTest_mem_rows J hT_def,
    iter_pushLaw J hj (rowOfTest_mem J hT_def) hlaw, fun u hu e he e' he' ↦ by
      change ZFSet.pair u (ZFSet.pair e e') ∈ apply _ j ↔ _
      rw [apply_insert_restrict_self J, mem_rowOfTest]
      exact ⟨fun h ↦ h.2.2.2, fun h ↦ ⟨hu, he, he', h⟩⟩⟩

/-! ### 3. Boundedness of supports below `ω₂` -/

/-- For `δ = aleph2In M.carrier`, every condition `p ∈ I.poset.P` already
belongs to `C.pool γ` for some earlier cut `γ ∈ δ`. -/
theorem iter_support_bounded_omega2 (I : C.Iter f δ)
    (hδ : δ = aleph2In M.carrier) {p : ZFSet.{u}} (hp : p ∈ I.poset.P) :
    ∃ γ ∈ δ, p ∈ C.pool γ := by
  have hpv := I.mem_iff.mp hp
  have hdm : dom p ∈ M.carrier := dom_mem hpv.mem
  have hdc : IsCountableIn M.carrier (dom p) := hpv.countable
  have hsub : dom p ⊆ aleph2In M.carrier := hδ ▸ hpv.bound
  have hinj : HasInjectionIn M.carrier (dom p) (aleph1In M.carrier) :=
    hasInjectionIn_trans hdm omega_mem aleph1In_mem hdc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨γ, hγ, hbound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hdm hsub hinj
  refine ⟨γ, hδ.symm ▸ hγ, mem_pool.mpr ⟨hpv.mem, hpv.sub, hpv.fn, hbound, hpv.pattern⟩⟩

end TopologyByExample.Forcing.CaptureTheta
