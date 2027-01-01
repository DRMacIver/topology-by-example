/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.Step
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The fusion of systems of nodes

Let `K` be a countable elementary submodel, and for each `i` let a set of settled systems in `K` be
given. Below each system `p` in `K` we construct a system `q` such that for each task `i` finitely
many settled systems are predense among those systems below `q` which make a node good for `i`. The
limit of a fusion sequence has this property when we omit the nodes which are good for a task, but
above a node of the level of the task which is not good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. It was adapted by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R O L W p q r E F a b x θ K : ZFSet.{u}} {i j k l m n : ℕ}

theorem def_good {t s e : (ℕ → ZFSet.{u}) → ZFSet.{u}} {f g : (ℕ → ZFSet.{u}) → ℕ} (hT : T ∈ V)
    (hR : R ∈ V) (hK : K ∈ V) (hW : W ∈ V) (hf : FilterMiller.Term V f)
    (hg : FilterMiller.Term V g) (ht : DefTerm V t) (he : DefTerm V e) (hs : DefTerm V s) :
    DefinablePred V (fun ρ ↦ Good V T R K W (f ρ) (g ρ) (t ρ) (e ρ) (s ρ)) := by
  have hF := fin_mem (conds_mem hT hR)
  unfold Good
  nddef [def_isJoin hT hR, hf.shift.shift.shift, hg.shift.shift, ht.shift.shift, he.shift.shift,
    hs.shift.shift]

/-- A finite union of sets with a bounded number of elements. -/
theorem encard_biUnion_le' {α : Type*} (I : Finset ℕ) (Z : ℕ → Set α) (c : ℕ → ℕ)
    (h : ∀ i ∈ I, (Z i).encard ≤ c i) : (⋃ i ∈ I, Z i).encard ≤ ((∑ i ∈ I, c i : ℕ) : ℕ∞) := by
  classical
  induction I using Finset.induction_on with
  | empty => simp
  | insert j I hj ih =>
    rw [Finset.set_biUnion_insert, Finset.sum_insert hj, Nat.cast_add]
    exact (Set.encard_union_le _ _).trans (add_le_add (h j (Finset.mem_insert_self j I))
      (ih fun i hi ↦ h i (Finset.mem_insert_of_mem hi)))

theorem sum_three_pow (m : ℕ) : m + ∑ i ∈ Finset.range m, 3 ^ i ≤ 3 ^ m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, pow_succ]
    have := Nat.one_le_pow m 3 (by norm_num)
    omega

/-- **A fusion sequence.** -/
theorem exists_sequence (hT : IsThinTree V T R) (hG : IsGuide V T R O θ K)
    (hW : IsSettledSet V T R K W) (hWV : W ∈ V) (hp : p ∈ K) (hpC : p ∈ conds V T R)
    (hne : ∃ x, x ∈ T) : ∃ s : ℕ → ZFSet.{u},
      (∃ f ∈ V, ∀ j q, ZFSet.pair (zfNat j) q ∈ f ↔ q = s j) ∧ Below (s 0) p ∧
        (∀ i, s i ∈ K ∧ s i ∈ conds V T R) ∧
        (∀ x ∈ T, x ∈ K → ∃ i, ∀ E a, Nd (s (i + 1)) (i + 2) E a → x ∈ E) ∧
          ∀ i, ∃ L, ∃ H ∈ fin V (conds V T R), ∃ x, (∀ g ∈ H, ZFSet.pair (zfNat i) g ∈ W) ∧
            (∀ E a, Nd (s i) (i + 1) E a →
              (ZFSet.pair E a ∈ L ↔ Good V T R K W i (3 ^ i) (s i) E a)) ∧
                IsStep V T R (s i) i x L H (s (i + 1)) := by
  have hTV := hT.mem
  have hRV := hT.rel_mem
  have hC := conds_mem hTV hRV
  have hK := hG.model
  have hKV : K ∈ V := hK.elem.1
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  -- make the first norms large
  obtain ⟨p₀, hp₀, hp₀j⟩ : ∃ p₀ ∈ K, ∃ E a U, IsJoin V T R p E a 3 U p₀ := by
    have hps := ((mem_conds hTV).mp hpC).2
    obtain ⟨l, -, hl⟩ := hps.exists_normFrom 3 0
    obtain ⟨E, a, hn⟩ := hps.exists_nd l
    obtain ⟨q, hq, h1, -, h2, h3, -⟩ := exists_part hT hpC hn
    have hpK : {p} ∈ K := hK.finite_mem hp (by simp) fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hp
    obtain ⟨p₀, hp₀, h⟩ := hG.join p hp hpC l E a hn 3 {p} hpK ((mem_fin hC).mpr
      ⟨fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hpC, by simp⟩) ⟨q, hq, h1, h2, h3 3 l hl le_rfl,
        fun r hr hrq ↦ ⟨p, ZFSet.mem_singleton.mpr rfl, r, hr, .refl, hrq.trans h1⟩⟩
    exact ⟨p₀, hp₀, E, a, _, h⟩
  obtain ⟨E₀, a₀, U₀, hp₀j⟩ := hp₀j
  -- an enumeration of the elements in the submodel
  obtain ⟨x₀, hx₀K, hx₀⟩ := hK.pick hG.tree_mem hne
  have hX : T ∩ K ∈ V := inter_mem hTV hKV
  obtain ⟨ν, hν, hνf, hνs⟩ := CreatureQSet.exists_repeating hX (isCountableIn_of_subset hX hKV
    (fun x hx ↦ (ZFSet.mem_inter.mp hx).2) hK.elem.2.1) (ZFSet.mem_inter.mpr ⟨hx₀, hx₀K⟩)
  let A := conds V T R ∩ K
  have hA : A ∈ V := inter_mem hC hKV
  have hFC := fin_mem hC
  have hF := fin_mem hTV
  have hFF := fin_mem (prod_mem hF hF)
  have h3 {f : (ℕ → ZFSet.{u}) → ℕ} (hf : FilterMiller.Term V f) :
    FilterMiller.Term V (fun ρ ↦ 3 ^ f ρ) := .pow (.const 3) hf
  have hdg := @def_good V _ T R W K
  have hds := @def_isStep V _ T R
  let Q (k p q : ZFSet.{u}) : Prop := NormFrom T R p (3 ^ (de ℕ k + 1)) (de ℕ k + 1) →
    ∃ L ∈ fin V (ZFSet.prod (fin V T) (fin V T)), ∃ H ∈ fin V (conds V T R), ∃ x ∈ T,
      ZFSet.pair k x ∈ ν ∧ (∀ g ∈ H, ZFSet.pair (zfNat (de ℕ k)) g ∈ W) ∧
        (∀ E ∈ V, ∀ a ∈ V, Nd p (de ℕ k + 1) E a →
          (ZFSet.pair E a ∈ L ↔ Good V T R K W (de ℕ k) (3 ^ de ℕ k) p E a)) ∧
            IsStep V T R p (de ℕ k) x L H q
  have hQ : Definable3 V Q := by
    unfold Definable3 Q
    nddef [def_normFrom hTV hRV, hdg hTV hRV hKV hWV, hds hTV hRV, h3]
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hA
    (ZFSet.mem_inter.mpr ⟨hp₀j.mem, hp₀⟩) hQ fun k hk p hpA ↦ by
      obtain ⟨hpC, hpK⟩ := ZFSet.mem_inter.mp hpA
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
      by_cases hn : NormFrom T R p (3 ^ (i + 1)) (i + 1)
      · obtain ⟨x, hx, -⟩ := hνf.2 _ hk
        obtain ⟨hxT, hxK⟩ := ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (hνf.1 hx)).2
        obtain ⟨L, hL, H, hH, hHW, hLg, q, hq, h⟩ := exists_step hT hG hW hpK hpC hn hxK hxT
        refine ⟨q, ZFSet.mem_inter.mpr ⟨h.mem, hq⟩, fun _ ↦ ?_⟩
        rw [show de ℕ (zfNat.{u} i) = i from nt_zfNat i]
        exact ⟨L, hL, H, hH, x, hxT, hx, hHW, fun E _ a _ ↦ hLg E a, h⟩
      · refine ⟨p, hpA, fun h ↦ (hn ?_).elim⟩
        rwa [show de ℕ (zfNat.{u} i) = i from nt_zfNat i] at h
  let s (i : ℕ) := apply f (zfNat i)
  have hsf j q : ZFSet.pair (zfNat j) q ∈ f ↔ q = s j :=
    pair_mem_iff_eq_apply hff (zfNat_mem_omega j)
  have hsA i : s i ∈ K ∧ s i ∈ conds V T R := by
    have h := ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (hff.1 ((hsf i _).mpr rfl))).2
    exact ⟨h.2, h.1⟩
  have hstep i := hfs _ (zfNat_mem_omega.{u} i)
  simp only [Q, show ∀ i, de ℕ (zfNat.{u} i) = i from nt_zfNat] at hstep
  have hnorm i : NormFrom T R (s i) (3 ^ (i + 1)) (i + 1) := by
    induction i with
    | zero =>
      have : s 0 = p₀ := hf0
      rw [this]
      exact hp₀j.norm.mono le_rfl (Nat.zero_le _)
    | succ i ih =>
      obtain ⟨L, -, H, -, x, -, -, -, -, h⟩ := hstep i ih
      exact h.norm
  have hstep' i := hstep i (hnorm i)
  refine ⟨s, ⟨f, hf, hsf⟩, ?_, hsA, fun x hxT hxK ↦ ?_, fun i ↦ ?_⟩
  · have : s 0 = p₀ := hf0
    exact this ▸ hp₀j.below
  · obtain ⟨i, -, hi⟩ := hνs x (ZFSet.mem_inter.mpr ⟨hxT, hxK⟩) 0
    obtain ⟨L, -, H, -, x', -, hx', -, -, h⟩ := hstep' i
    obtain rfl := (hνf.2 _ (zfNat_mem_omega i)).unique hi hx'
    exact ⟨i, fun E a hn ↦ h.full E (hn.mem_model (hK.trans (hsA (i + 1)).1)).1 a
      (hn.mem_model (hK.trans (hsA (i + 1)).1)).2 hn⟩
  · obtain ⟨L, -, H, hH, x, -, -, hHW, hLg, h⟩ := hstep' i
    exact ⟨L, H, hH, x, hHW, fun E a hn ↦ hLg E (hn.mem_model (hK.trans (hsA i).1)).1 a
      (hn.mem_model (hK.trans (hsA i).1)).2 hn, h⟩

/-- **Fusion.** Below each system `p` in the submodel there is a system `q` such that for each task
`i` there is a finite set `H` of settled systems with the following property. Let `r` be stronger
than `q`, and let the traces of the nodes of `r` be good for the task `i` as soon as they contain
all elements of the submodel in these nodes. Then `r` is compatible with an element of `H`. -/
theorem exists_fusion_with_domain (hT : IsThinTree V T R) (hG : IsGuide V T R O θ K)
    (hW : IsSettledSet V T R K W) (hWV : W ∈ V) (hp : p ∈ K) (hpC : p ∈ conds V T R)
    (hne : ∃ x, x ∈ T) : ∃ q ∈ conds V T R, Below q p ∧ (∀ x, InDom q x ↔ x ∈ T ∧ x ∈ K) ∧
      ∀ i : ℕ, ∃ H ∈ fin V (conds V T R), (∀ g ∈ H, ZFSet.pair (zfNat i) g ∈ W) ∧
        ∀ r ∈ conds V T R, Below r q → (∀ p' ∈ K, p' ∈ conds V T R → Below r p' → ∀ k E a l F b,
          NormFrom T R r (3 ^ i) k → Nd r k E a → Nd p' l F b → Trace p' E a F b →
            (∀ x ∈ a, x ∈ K → x ∈ b) → Good V T R K W i (3 ^ i) p' F b) → Compat V T R r H := by
  have hTV := hT.mem
  have hRV := hT.rel_mem
  have hKV : K ∈ V := hG.model.elem.1
  obtain ⟨s, ⟨f, hf, hsf⟩, hs0, hsK, hsx, hstep⟩ := exists_sequence hT hG hW hWV hp hpC hne
  have hsV i : s i ∈ V := ((mem_conds hTV).mp (hsK i).2).1
  have hss i : IsSys T R (s i) := ((mem_conds hTV).mp (hsK i).2).2
  have hV {i j E a} (h : Nd (s i) j E a) := h.mem_model (hsV i)
  have hb i : Below (s (i + 1)) (s i) := by
    obtain ⟨_, _, _, _, _, _, h⟩ := hstep i
    exact h.below
  have hagree i j (hj : j ≤ i + 1) E a : Nd (s (i + 1)) j E a ↔ Nd (s i) j E a := by
    obtain ⟨_, _, _, _, _, _, h⟩ := hstep i
    exact ⟨fun h' ↦ (h.agree j hj E (hV h').1 a (hV h').2).mp h',
      fun h' ↦ (h.agree j hj E (hV h').1 a (hV h').2).mpr h'⟩
  have hup {i n E a} (h : Norm T R (s (i + 1)) n (i + 1) E a) :
      Norm T R (s (i + 1 + 1)) n (i + 1) E a := fun Y hY hc ↦ by
    obtain ⟨E', a', h1, h2⟩ := h Y hY hc
    exact ⟨E', a', (hagree (i + 1) (i + 1 + 1) le_rfl E' a').mpr h1, h2⟩
  -- the norms on the diagonal
  have hdiag i E a (h : Nd (s (i + 1)) (i + 1) E a) :
      (Good V T R K W i (3 ^ i) (s i) E a ∧ Norm T R (s (i + 1 + 1)) (3 ^ i) (i + 1) E a) ∨
        Norm T R (s (i + 1 + 1)) (3 ^ (i + 1)) (i + 1) E a := by
    obtain ⟨L, H, -, x, -, hL, hi⟩ := hstep i
    have h' := (hagree i (i + 1) le_rfl E a).mp h
    by_cases hg : ZFSet.pair E a ∈ L
    · exact .inl ⟨(hL E a h').mp hg, hup (hi.good E (hV h').1 a (hV h').2 h' hg).1⟩
    · exact .inr (hup (hi.bad E (hV h').1 a (hV h').2 h' hg))
  have hfs : IsFusionSeq T R s := by
    refine ⟨hss, hagree, hb, fun n ↦ ⟨n + 1, fun j hj E a h ↦ ?_⟩, fun i x hx ↦ ?_⟩
    · obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      have h1 : n ≤ 3 ^ j := (Nat.le_of_succ_le_succ hj).trans (Nat.lt_pow_self (by norm_num)).le
      rcases hdiag j E a h with ⟨-, h⟩ | h
      exacts [h.mono h1, h.mono (h1.trans (Nat.pow_le_pow_right (by norm_num) (Nat.le_succ j)))]
    · obtain ⟨j, E, a, hn, hxE⟩ := id hx
      obtain ⟨m, hm⟩ := hsx x ((hss i).sub hn hxE)
        (hx.mem_submodel hG.model hTV (hsK i).1 (hss i))
      exact ⟨m + 2, fun E a h ↦ hm E a ((hagree (m + 1) (m + 2) le_rfl E a).mp h)⟩
  obtain ⟨L, hLV, hL⟩ := exists_limit hTV hf hsf hss
  have hLs := hfs.isSys_limit hL
  have hLb := hfs.below_limit hL
  -- omit the nodes which become good above a node which is not good
  let φ (j : ℕ) (E a : ZFSet.{u}) : Prop := ∀ j' : ℕ, j' ≤ j → ∀ F ∈ V, ∀ b ∈ V, Nd L j' F b →
    Above F b E a → ∀ i : ℕ, i + 1 ≤ j' → ∀ E₀ ∈ V, ∀ a₀ ∈ V, Nd L (i + 1) E₀ a₀ →
      Above E₀ a₀ F b → ∀ p₁ ∈ V, ZFSet.pair (zfNat j') p₁ ∈ f → ∀ p₂ ∈ V,
        ZFSet.pair (zfNat i) p₂ ∈ f → Good V T R K W i (3 ^ i) p₁ F b →
          Good V T R K W i (3 ^ i) p₂ E₀ a₀
  have hφ {j E a} : φ j E a ↔ ∀ j' ≤ j, ∀ F b, Nd L j' F b → Above F b E a → ∀ i, i + 1 ≤ j' →
      ∀ E₀ a₀, Nd L (i + 1) E₀ a₀ → Above E₀ a₀ F b → Good V T R K W i (3 ^ i) (s j') F b →
        Good V T R K W i (3 ^ i) (s i) E₀ a₀ := by
    refine ⟨fun h j' hj F b hF ha i hi E₀ a₀ h₀ ha₀ ↦ ?_,
      fun h j' hj F _ b _ hF ha i hi E₀ _ a₀ _ h₀ ha₀ p₁ _ h₁ p₂ _ h₂ ↦ ?_⟩
    · exact h j' hj F (hF.mem_model hLV).1 b (hF.mem_model hLV).2 hF ha i hi E₀
        (h₀.mem_model hLV).1 a₀ (h₀.mem_model hLV).2 h₀ ha₀ _ (hsV j') ((hsf _ _).mpr rfl) _
          (hsV i) ((hsf _ _).mpr rfl)
    · rw [(hsf _ _).mp h₁, (hsf _ _).mp h₂]
      exact h j' hj F b hF ha i hi E₀ a₀ h₀ ha₀
  have hφd : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ φ (de ℕ (ρ 0)) (ρ 1) (ρ 2)) := by
    have h3 {f : (ℕ → ZFSet.{u}) → ℕ} (hf : FilterMiller.Term V f) :
      FilterMiller.Term V (fun ρ ↦ 3 ^ f ρ) := .pow (.const 3) hf
    have hdg := @def_good V _ T R W K
    unfold φ
    nddef [hdg hTV hRV hKV hWV, h3]
  obtain ⟨q, hqV, hqs, hqn⟩ := exists_thinned hTV hLV hLs hφd
  have hnorm j E a (h : Nd L j E a) (hP : φ j E a) : Norm T R q (j - 1) j E a := by
    intro Y hY hc
    classical
    choose! E₀ a₀ h₀ ha₀ using fun i (hi : i + 1 ≤ j) ↦ hLs.exists_pred hi h
    -- the tasks for which the trace is not good
    let I := (Finset.range j).filter fun i ↦ ¬ Good V T R K W i (3 ^ i) (s i) (E₀ i) (a₀ i)
    have hI {i} (hi : i ∈ I) : i + 1 ≤ j ∧ ¬ Good V T R K W i (3 ^ i) (s i) (E₀ i) (a₀ i) := by
      obtain ⟨h1, h2⟩ := Finset.mem_filter.mp hi
      exact ⟨Finset.mem_range.mp h1, h2⟩
    have hj1 : Nd (s (j + 1)) j E a := (hfs.nd_limit hL (Nat.le_succ j)).mp h
    have hYi i (hi : i ∈ I) : ∃ Z : Set ZFSet.{u}, (∀ y ∈ Z, y ∈ T) ∧ Z.encard ≤ (3 ^ i : ℕ) ∧
        ∀ E' a', Nd (s (j + 1)) (j + 1) E' a' → Above E a E' a' → Off R a' E Z →
          ¬ Good V T R K W i (3 ^ i) (s (j + 1)) E' a' := by
      by_contra hno
      push Not at hno
      have hg := good_of_succ (n := 3 ^ i) hT hG hW (hsK (j + 1)).1 (hsK (j + 1)).2 hj1 hno
      exact (hI hi).2 (hφ.mp hP j le_rfl E a h .refl i (hI hi).1 _ _ (h₀ i (hI hi).1)
        (ha₀ i (hI hi).1) (hg.mono (hb j)))
    choose! Z hZT hZc hZ using hYi
    have hcard : ∃ N : ℕ, Norm T R L N j E a ∧ j - 1 + ∑ i ∈ I, 3 ^ i ≤ N := by
      rcases j with _ | j
      · refine ⟨0, hLs.succ h, ?_⟩
        have : I = ∅ := Finset.eq_empty_of_forall_notMem fun i hi ↦ absurd (hI hi).1 (by omega)
        simp [this]
      · have hsub : I ⊆ Finset.range (j + 1) := Finset.filter_subset _ _
        rcases hdiag j E a (hL.nd.mp h) with ⟨hg, hn⟩ | hn
        · refine ⟨_, hL.norm hn, le_trans ?_ (sum_three_pow j)⟩
          refine Nat.add_le_add_left (Finset.sum_le_sum_of_subset fun i hi ↦ ?_) _
          refine Finset.mem_range.mpr (lt_of_le_of_ne (Nat.le_of_succ_le_succ (hI hi).1) ?_)
          rintro rfl
          obtain ⟨h1, h2⟩ := hLs.eq_of_above (h₀ i le_rfl) h (ha₀ i le_rfl) .refl
          exact (hI hi).2 (h1.symm ▸ h2.symm ▸ hg)
        · refine ⟨_, hL.norm hn, le_trans ?_ (sum_three_pow (j + 1))⟩
          exact add_le_add (by omega) (Finset.sum_le_sum_of_subset hsub)
    obtain ⟨N, hN, hle⟩ := hcard
    obtain ⟨E', a', h', ha', hoff⟩ := hN (Y ∪ ⋃ i ∈ I, Z i) (by
      rintro y (hy | hy)
      · exact hY y hy
      · obtain ⟨i, hi, hy⟩ := Set.mem_iUnion₂.mp hy
        exact hZT i hi y hy) ((Set.encard_union_le _ _).trans ((add_le_add hc
          (encard_biUnion_le' I Z _ hZc)).trans (by exact_mod_cast hle)))
    have hoffY : Off R a' E Y := fun x hx hxE y hy ↦ hoff x hx hxE y (.inl hy)
    refine ⟨E', a', (hqn _ _ _).mpr ⟨h', hφ.mpr fun j' hj' F b hF ha i hi E₁ a₁ h₁ ha₁ hg ↦ ?_⟩,
      ha', hoffY⟩
    rcases Nat.le_succ_iff.mp hj' with hj' | rfl
    · -- a node below the given one
      obtain ⟨F', b', hF', hab⟩ := hLs.exists_pred hj' h
      obtain ⟨rfl, rfl⟩ := hLs.eq_of_above hF hF' ha (hab.trans ha')
      exact hφ.mp hP j' hj' F b hF hab i hi E₁ a₁ h₁ ha₁ hg
    · obtain ⟨rfl, rfl⟩ := hLs.eq_of_above hF h' ha .refl
      rcases Nat.le_succ_iff.mp hi with hi | hi
      · obtain ⟨rfl, rfl⟩ := hLs.eq_of_above h₁ (h₀ i hi) ha₁ ((ha₀ i hi).trans ha')
        by_contra hng
        have hiI : i ∈ I := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, hng⟩
        exact hZ i hiI F b (hL.nd.mp hF) ha' (fun x hx hxE y hy ↦ hoff x hx hxE y
          (.inr (Set.mem_iUnion₂.mpr ⟨i, hiI, hy⟩))) hg
      · obtain rfl : i = j := by omega
        obtain ⟨rfl, rfl⟩ := hLs.eq_of_above h₁ hF ha₁ .refl
        exact hg.mono (hb i)
  have hthin : IsThinned T R L φ q := by
    refine ⟨hqs, fun {j E a} ↦ hqn j E a, fun E a _ ↦ hφ.mpr fun j' hj' F b _ _ i hi ↦ ?_,
      fun j E a E' a' _ _ ha hP ↦ hφ.mpr fun j' hj' F b hF hab ↦ ?_,
        fun n ↦ ⟨n + 1, fun j hj E a h hP ↦ (hnorm j E a h hP).mono (by omega)⟩,
          fun j E a h hP ↦ (hnorm j E a h hP).mono (Nat.zero_le _)⟩
    · omega
    · exact hφ.mp hP j' (hj'.trans (Nat.le_succ j)) F b hF (hab.trans ha)
  have hqS := hthin.isSys hLs
  have hqL := hthin.below hLs
  have hqx x (hxT : x ∈ T) (hxK : x ∈ K) : InDom q x := by
    obtain ⟨i, hi⟩ := hsx x hxT hxK
    obtain ⟨E, a, hn⟩ := (hss (i + 1)).exists_nd (i + 2)
    exact hqL.1 x ((hLb (i + 1)).1 x (hn.inDom (hi E a hn)))
  have hdom x : InDom q x ↔ x ∈ T ∧ x ∈ K := by
    refine ⟨fun hx ↦ ?_, fun h ↦ hqx x h.1 h.2⟩
    obtain ⟨i, hi⟩ := (hfs.inDom_limit hL).mp ((hthin.inDom_iff hLs).mp hx)
    have hiK := hi.mem_submodel hG.model hTV (hsK i).1 (hss i)
    obtain ⟨j, E, a, hn, hxE⟩ := hi
    exact ⟨(hss i).sub hn hxE, hiK⟩
  refine ⟨q, (mem_conds hTV).mpr ⟨hqV, hqS⟩, hqL.trans ((hLb 0).trans hs0), hdom, fun i ↦ ?_⟩
  obtain ⟨L', H, hH, x, hHW, hL', hi⟩ := hstep i
  refine ⟨H, hH, hHW, fun r hr hrq hgood ↦ ?_⟩
  have hrs := ((mem_conds hTV).mp hr).2
  obtain ⟨k₀, -, hk₀⟩ := hrs.exists_normFrom (3 ^ i) 0
  obtain ⟨k₁, hk₁⟩ := hqS.exists_trace hrs hrq (i + 1)
  obtain ⟨E, a, hE⟩ := hrs.exists_nd (max k₀ k₁)
  obtain ⟨l, hl, F, b, hF, ht⟩ := hk₁ _ (le_max_right _ _) E a hE
  obtain ⟨hFL, hP⟩ := (hqn _ _ _).mp hF
  have hrl l := hrq.trans (hqL.trans (hLb l))
  have hg : Good V T R K W i (3 ^ i) (s l) F b := by
    refine hgood (s l) (hsK l).1 (hsK l).2 (hrl l) (max k₀ k₁) E a l F b
      (hk₀.mono le_rfl (le_max_left _ _)) hE (hL.nd.mp hFL) ?_ fun x hx hxK ↦ ?_
    · have hd x (hx : InDom (s l) x) : InDom q x := hqL.1 x ((hLb l).1 x hx)
      exact ⟨ht.1, fun x hx hxl ↦ ht.2.1 x hx (hd x hxl), fun x hxl ↦ ht.2.2 x (hd x hxl)⟩
    · exact (ht.2.2 x (hqx x (hrs.sub hE (hrs.mem hE hx)) hxK)).mp hx
  obtain ⟨E₀, a₀, h₀, ha₀⟩ := hLs.exists_pred hl hFL
  have hg₀ := hφ.mp hP l le_rfl F b hFL .refl i hl E₀ a₀ h₀ ha₀ hg
  have h₀' : Nd (s i) (i + 1) E₀ a₀ := (hagree i (i + 1) le_rfl E₀ a₀).mp (hL.nd.mp h₀)
  refine (hi.good E₀ (hV h₀').1 a₀ (hV h₀').2 h₀' ((hL' _ _ h₀').mpr hg₀)).2 r hr (hrl (i + 1))
    (max k₀ k₁) E (hE.mem_model ((mem_conds hTV).mp hr).1).1 a
      (hE.mem_model ((mem_conds hTV).mp hr).1).2 hE ?_
  exact ⟨fun x hx ↦ ht.1 (ha₀.1 hx), fun x hx ↦
    (ht.2.2 x (hF.inDom (ha₀.1 hx))).trans (ha₀.2 x hx)⟩

/-- The fusion condition contains every point of the tree belonging to the submodel. -/
theorem exists_fusion (hT : IsThinTree V T R) (hG : IsGuide V T R O θ K)
    (hW : IsSettledSet V T R K W) (hWV : W ∈ V) (hp : p ∈ K) (hpC : p ∈ conds V T R)
    (hne : ∃ x, x ∈ T) : ∃ q ∈ conds V T R, Below q p ∧ (∀ x ∈ T, x ∈ K → InDom q x) ∧
      ∀ i : ℕ, ∃ H ∈ fin V (conds V T R), (∀ g ∈ H, ZFSet.pair (zfNat i) g ∈ W) ∧
        ∀ r ∈ conds V T R, Below r q → (∀ p' ∈ K, p' ∈ conds V T R → Below r p' → ∀ k E a l F b,
          NormFrom T R r (3 ^ i) k → Nd r k E a → Nd p' l F b → Trace p' E a F b →
            (∀ x ∈ a, x ∈ K → x ∈ b) → Good V T R K W i (3 ^ i) p' F b) → Compat V T R r H := by
  obtain ⟨q, hq, hbelow, hdom, htasks⟩ := exists_fusion_with_domain hT hG hW hWV hp hpC hne
  exact ⟨q, hq, hbelow, fun x hx hxK ↦ (hdom x).mpr ⟨hx, hxK⟩, htasks⟩

end TopologyByExample.Forcing.CompactLSpaces
