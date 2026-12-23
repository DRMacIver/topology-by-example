/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Limit
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Iterations of the tree poset add no reals

By induction on the length, filters have uniform extensions between any two stages of an iteration
of the tree poset, and the stages add no countable subsets of sets of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {P : ForcingPoset M.carrier}
  {θ θ₀ K X Z n a b c f o p q r : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The poset has lower bounds of generic sequences for submodels with given parameters. -/
@[expose] def HasMasters (P : ForcingPoset M.carrier) : Prop :=
  ∀ q ∈ P.P, ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) → ∃ θ K, Model M.carrier θ K ∧
    (∀ x ∈ l, x ∈ K) ∧ ∃ r, P.Le r q ∧ ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, P.Le r u

/-- Posets with master conditions add no sequences. -/
theorem HasMasters.sequence_mem (h : HasMasters P) (hG : IsGeneric P G) (hZ : Z ∈ M.carrier)
    (hf : f ∈ (M.extend P hG).carrier) (hfZ : ZFSet.IsFunc ZFSet.omega Z f) : f ∈ M.carrier := by
  let W := ZFSet.prod ZFSet.omega.{u} Z
  have hW : W ∈ M.carrier := prod_mem omega_mem hZ
  obtain ⟨E, hE, hmono, hfE⟩ := exists_decisions M _ hG hf hW
  let R (n t : ZFSet.{u}) := ∃ x ∈ Z, ∃ z ∈ W, z = ZFSet.pair n x ∧ ZFSet.pair t z ∈ E
  let T (n t : ZFSet.{u}) := R n t ∨ ∀ y ∈ P.P, ZFSet.pair y t ∈ P.le → ¬ R n y
  have hT : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∃ x ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair (ρ 1) x ∧ ZFSet.pair (ρ 0) z ∈ ρ 4) ∨
      ∀ y ∈ ρ 5, ZFSet.pair y (ρ 0) ∈ ρ 6 →
        ¬ ∃ x ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair (ρ 1) x ∧ ZFSet.pair y z ∈ ρ 4) :=
    (PureDelta0.bex 2 (.bex 4 ((PureDelta0.isPair 3 1 0).and (PureDelta0.pair_mem 2 0 6)))).or
      (.ball 5 ((PureDelta0.pair_mem 0 1 7).imp (PureDelta0.bex 3 (.bex 5
        ((PureDelta0.isPair 4 1 0).and (PureDelta0.pair_mem 2 0 7)))).not))
  have hTmono {n q t : ZFSet.{u}} (hqt : P.Le q t) (h : T n t) : T n q := by
    rcases h with ⟨x, hx, z, hz, he, h⟩ | h
    exacts [.inl ⟨x, hx, z, hz, he, hmono t q z hqt h⟩,
      .inr fun y hy hyq ↦ h y hy (P.le_trans hyq hqt)]
  have hQ : Definable1 M.carrier (fun t ↦ ∀ n ∈ ZFSet.omega, T n t) :=
    (DefinablePred.ball_const TransitiveModel.trans omega_mem ((hT.toDefinable2 (M := M.carrier)
      [Z, W, E, P.P, P.le] (by simp [hZ, hW, hE, P.P_mem, P.le_mem])).reindex
        (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨t, htG, ht, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
    obtain ⟨θ, K, hK, hl, r, hrq, hr⟩ := h q hq [Z, W, E, P.P, P.le]
      (by simp [hZ, hW, hE, P.P_mem, P.le_mem])
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
    obtain ⟨hZK, hWK, hEK, hPK, hLK⟩ := hl
    refine ⟨r, hrq.mem_left, hrq, fun n hn ↦ ?_⟩
    have hnK := hK.countable_subset (hK.omega_mem hZK) isCountableIn_omega hn
    obtain ⟨u, hu, hru⟩ := hr (ZFSet.sep (T n) P.P) (hK.sep hPK hT [n, Z, W, E, P.P, P.le]
      (by simp [hnK, hZK, hWK, hEK, hPK, hLK]) fun _ _ ↦ Iff.rfl) ZFSet.sep_subset fun p hp ↦ by
        by_cases h : ∃ y ∈ P.P, ZFSet.pair y p ∈ P.le ∧ R n y
        · obtain ⟨y, hy, hyp, h⟩ := h
          exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, .inl h⟩, hyp⟩
        · push Not at h
          exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, .refl hp⟩
    exact hTmono hru (ZFSet.mem_sep.mp hu).2
  have he : f = ZFSet.sep (fun z ↦ ZFSet.pair t z ∈ E) W := by
    ext z
    rw [ZFSet.mem_sep]
    refine ⟨fun hz ↦ ⟨hfZ.1 hz, ?_⟩, fun ⟨hz, h⟩ ↦ (hfE z hz).mpr ⟨t, htG, h⟩⟩
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfZ.1 hz)
    obtain ⟨x', hx', _, hw, rfl, h⟩ := (ht n hn).resolve_right fun h ↦ by
      obtain ⟨p, hpG, hp⟩ := (hfE _ (hfZ.1 hz)).mp hz
      obtain ⟨r, -, hrt, hrp⟩ := hG.directed htG hpG
      exact h r hrt.mem_left hrt ⟨x, hx, _, hfZ.1 hz, rfl, hmono p r _ hrp hp⟩
    obtain rfl := (isFunction_of_isFunc hfZ).2 n x x' hz ((hfE _ hw).mpr ⟨t, htG, h⟩)
    exact h
  rw [he]
  exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M.carrier) [t, E]
    (by simp [hE, TransitiveModel.trans P.P_mem (hG.subset htG)])).of_iff fun _ _ ↦ Iff.rfl) hW

/-- Posets with master conditions add no countable subsets of ground-model sets. -/
theorem HasMasters.noNew (h : HasMasters P) : NoNew P := by
  intro G hG A hA x hx hxA hxc
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨y, hy⟩
  · exact empty_mem _
  obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hx omega_mem hy hxc
  have hfA : ZFSet.IsFunc ZFSet.omega A f := ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfs.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hxA hb⟩, hfs.1.2⟩
  have hfM := h.sequence_mem hG hA hf hfA
  convert ran_mem hfM using 1
  ext z
  rw [mem_ran]
  constructor
  · intro hz
    obtain ⟨k, -, hk⟩ := hfs.2 z hz
    exact ⟨k, hk⟩
  · rintro ⟨k, hk⟩
    exact (ZFSet.pair_mem_prod.mp (hfs.1.1 hk)).2

/-- Towers exist, with given parameters in the first submodel. -/
theorem exists_ctx (hS : TreeIter S o) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ θ₀ θ K X n, Ctx S o θ₀ θ K X n ∧ ∀ x ∈ l, x ∈ K := by
  have hPw := powersetIn_mem (M := M.carrier) (full S).P_mem
  obtain ⟨θ₀, K, hK, hKl⟩ := exists_model_list (V := M.carrier) ([(full S).P, (full S).le,
    powersetIn M.carrier (full S).P, o, binPairs M.carrier] ++ l) (by
      intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl
        exacts [(full S).P_mem, (full S).le_mem, hPw, hS.top.1, binPairs_mem]
      · exact hl x hx)
  have hKM := hK.elem.1
  have hc : powersetIn M.carrier (ZFSet.prod K (b3FinSubsetsIn M.carrier (ZFSet.prod K
      (binPairs M.carrier)))) ∈ M.carrier :=
    powersetIn_mem (prod_mem hKM (b3FinSubsetsIn_mem (prod_mem hKM binPairs_mem)))
  obtain ⟨θ, X, hX, hXl⟩ := exists_model_list (V := M.carrier) [(full S).P, (full S).le,
    powersetIn M.carrier (full S).P, o, K, binPairs M.carrier, powersetIn M.carrier K,
      powersetIn M.carrier (ZFSet.prod K (b3FinSubsetsIn M.carrier (ZFSet.prod K
        (binPairs M.carrier))))] (by
          simp [(full S).P_mem, (full S).le_mem, hPw, hS.top.1, hKM, binPairs_mem,
            powersetIn_mem hKM, hc])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hXl
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩ := hXl
  obtain ⟨n, hn⟩ := exists_tower hX.mem hX.regular hX.large S.κ_mem S.κ_ord hKM hK.elem.2.1
    (hX.hered h₅) hX.elem.1 hX.elem.2.1 hX.elem.2.2.1
  exact ⟨θ₀, θ, K, X, n, ⟨hS, ⟨hK, hKl _ (by simp), hKl _ (by simp), hK.hered (hKl _ (by simp)),
    hKl _ (by simp), hKl _ (by simp)⟩, hn, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩,
      fun x hx ↦ hKl x (List.mem_append.mpr (.inr hx))⟩

/-- The stage `a` has master conditions if filters have uniform extensions from the first stage to
the stage `a`. -/
theorem hasMasters_of_step (hS : TreeIter S o) (ha : a ∈ insert κ κ)
    (h : ∀ θ₀ θ K X n, Ctx S o θ₀ θ K X n → a ∈ K → ∅ ∈ K → Step S K n ∅ a) :
    HasMasters (csIterPoset M S ha) := by
  intro q hq l hl
  have haM := csIter_mem_M S ha
  have hqM := TransitiveModel.trans (csIterPoset M S ha).P_mem hq
  obtain ⟨hqP, hqa⟩ := (mem_stage ha).mp hq
  obtain ⟨θ₀, θ, K, X, n, hC, hKl⟩ := exists_ctx hS (a :: q :: ∅ :: l) (by
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | rfl | rfl | hx
    exacts [haM, hqM, empty_mem _, hl x hx])
  have haK := hKl a (by simp)
  have hqK := hKl q (by simp)
  have h0K : ∅ ∈ K := hKl ∅ (by simp)
  have hone : (∅ : ZFSet.{u}) ∈ (full S).P := (full S).one_mem_P
  have hd0 (y : ZFSet.{u}) : dom ∅ ⊆ y := fun x hx ↦ by
    obtain ⟨_, h⟩ := mem_dom.mp hx
    exact (ZFSet.notMem_empty _ h).elim
  have hr0 (p : ZFSet.{u}) : restrict p ∅ = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨-, y, hy, -⟩ := mem_restrict.mp hx
    exact ZFSet.notMem_empty _ hy
  have he {x} (hx : x ∈ (full S).P) (hd : dom x ⊆ ∅) : x = ∅ := by
    rw [← restrict_self (spec_of hx).2.1 hd, hr0]
  have hs0 {x : ZFSet.{u}} : x ∈ ({∅} : ZFSet.{u}) ↔ x = ∅ := ZFSet.mem_singleton
  have hg : Filt S K ∅ {∅} := by
    refine ⟨fun t ht ↦ ?_, fun t _ t' _ hd hle ↦ hs0.mpr (he hle.mem_right hd),
      fun D _ hDs hDd ↦ ?_⟩
    · rw [hs0.mp ht]
      exact ⟨h0K, hone, hd0 _⟩
    · obtain ⟨d, hd, -⟩ := hDd ∅ hone (hd0 _)
      exact ⟨d, hd, hs0.mpr (he (hDs d hd).1 (hDs d hd).2)⟩
  have hgt : InTower n ∅ {∅} := fun N hN ↦ (hC.params hN).model.finite_mem (hC.K_sub hN h0K)
    ((Set.finite_singleton ∅).subset fun x hx ↦ hs0.mp hx) fun x hx ↦ by
      rw [hs0.mp hx]
      exact hC.K_sub hN h0K
  have hsuit : Suit S n ∅ a {∅} ∅ := by
    refine ⟨hone, hd0 _, fun t ht ↦ by
      rw [hs0.mp ht]
      exact .refl hone, fun ξ N hξ _ _ ↦ ⟨hone, hd0 _,
      fun D _ hDs hDd v hv hvd _ ↦ ?_⟩⟩
    obtain ⟨d, hd, -⟩ := hDd ∅ hone (hd0 _)
    have hd' := he (hDs d hd).1 (hDs d hd).2
    subst hd'
    rw [he hv hvd]
    exact ⟨∅, hd, hC.K_sub hξ h0K, ∅, hone, hd0 _, .refl hone, .refl hone⟩
  obtain ⟨g, -, hgF, hqg, hu⟩ := h θ₀ θ K X n hC haK h0K {∅} hg hgt q hqK hqP hqa
    (by rw [hr0]; exact hs0.mpr rfl) ⟨∅, hsuit⟩
  obtain ⟨r, -, hra, -, hrl⟩ := hu ∅ hone hsuit
  refine ⟨θ₀, K, hC.base.model, fun x hx ↦ hKl x (by simp [hx]), r,
    (le_stage ha hra hqa).mpr (hrl q hqg), fun D hD hDs hDd ↦ ?_⟩
  have hm {x} (hx : x ∈ D) := (mem_stage ha).mp (hDs hx)
  obtain ⟨u, hu, hug⟩ := hgF.meets D hD (fun x hx ↦ hm hx) fun x hx hxa ↦ by
    obtain ⟨d, hd, hdx⟩ := hDd x ((mem_stage ha).mpr ⟨hx, hxa⟩)
    exact ⟨d, hd, (le_stage ha (hm hd).2 hxa).mp hdx⟩
  exact ⟨u, hu, (le_stage ha hra (hm hu).2).mpr (hrl u hug)⟩

/-- The first stage is a stage. -/
theorem empty_stage (S : CSIterSpec M κ) : ∅ ∈ insert κ κ :=
  ZFSet.mem_insert_iff.mpr (((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem S.κ_ord).mp
    (ZFSet.empty_subset κ)))

/-- **Uniform extensions** exist between any two stages. -/
theorem TreeIter.step (hS : TreeIter S o) (a : ZFSet.{u}) (ha : a ∈ insert κ κ) :
    ∀ θ₀ θ K X n, Ctx S o θ₀ θ K X n → a ∈ K → ∀ b ∈ K, b ∈ insert κ κ → b ⊆ a →
      Step S K n b a := by
  induction a using ZFSet.inductionOn with
  | h a ih =>
  intro θ₀ θ K X n hC haK b hbK hbκ hba
  have hao := csIter_isOrdinal S ha
  have haκ := stage_subset S ha
  have haI {c} (hc : c ∈ a) : c ∈ insert κ κ := ZFSet.mem_insert_of_mem _ (haκ hc)
  have hbo := csIter_isOrdinal S hbκ
  rcases (hbo.subset_iff_eq_or_mem hao).mp hba with rfl | hba
  · exact hC.step_self haK ha
  by_cases hsucc : ∃ c ∈ a, a = insert c c
  · obtain ⟨c, hcK, hca, hac⟩ := hC.base.model.witness haK (PureDelta0.isSucc 0 1) [a]
      (by simpa using haK) (fun _ _ ↦ Iff.rfl) hsucc
    change a = insert c c at hac
    have hbc : b ⊆ c := by
      rw [hac] at hba
      rcases ZFSet.mem_insert_iff.mp hba with rfl | h
      exacts [fun _ h ↦ h, (hao.mem hca).isTransitive _ h]
    have hstep := ih c hca (haI hca)
    have hnn : NoNew (before S (haκ hca)) := (hasMasters_of_step hS (haI hca)
      fun θ₀ θ K X n hC hcK h0 ↦ hstep θ₀ θ K X n hC hcK ∅ h0 (empty_stage S)
        (ZFSet.empty_subset _)).noNew
    have h₂ := hC.step_succ (haκ hca) hcK hnn
    rw [← hac] at h₂
    exact hC.comp hbK (haI hba) hcK (haI hca) hbc ha (hao.isTransitive _ hca)
      (hstep θ₀ θ K X n hC hcK b hbK hbκ hbc) h₂
  · refine hC.step_limit ha (fun c hc ↦ ?_) (fun c hcK c' hcK' hca hcc hca' ↦
      ih c' hca' (haI hca') θ₀ θ K X n hC hcK' c hcK (haI hca) hcc) hbK hba
    have hs : insert c c ⊆ a := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [hc, hao.isTransitive _ hc hx]
    exact (((ZFSet.isOrdinal_succ (hao.mem hc)).subset_iff_eq_or_mem hao).mp hs).resolve_left
      fun h ↦ hsucc ⟨c, hc, h.symm⟩

/-- **Iterations of the tree poset add no countable sets** of elements of the ground model. -/
theorem TreeIter.noNew (hS : TreeIter S o) (ha : a ∈ insert κ κ) : NoNew (csIterPoset M S ha) :=
  (hasMasters_of_step hS ha fun θ₀ θ K X n hC haK h0 ↦
    hS.step a ha θ₀ θ K X n hC haK ∅ h0 (empty_stage S) (ZFSet.empty_subset _)).noNew

end TopologyByExample.Forcing.NoNewReals
