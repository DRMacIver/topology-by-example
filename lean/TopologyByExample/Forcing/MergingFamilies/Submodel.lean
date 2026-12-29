/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Submodel
public import TopologyByExample.Forcing.MergingFamilies.Poset

/-!
# Fusion over a countable submodel, and properness

Suppose that for each condition in a countable submodel and each task there are, near the stem, many
steps to stems of conditions of the submodel which do the task. Then each condition of the submodel
contains a condition with the same stem below which the conditions of the submodel doing any given
task are predense. With the lemma on near extensions it follows that the forcing with trees
of finite sets relative to a merging family is proper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H E N x θ : ZFSet.{u}}
  {c d p q r : Set (Finset ℕ)} {o s t : Finset ℕ}

/-- The steps from the stem `t` of `r` to stems of conditions of `N` contained in `r` with the
property `D`. -/
def StepsInto (H N : ZFSet.{u}) (D : Set (Finset ℕ) → Prop) (r : Set (Finset ℕ))
    (t : Finset ℕ) : Set (Finset ℕ) :=
  {u ∈ Steps r t | ∃ d, st d ∈ N ∧ IsCond H d (t ∪ u) ∧ d ⊆ r ∧ D d}

/-- **Fusion over a countable submodel.** -/
theorem exists_fusion_model (hH : Merging V H) (hm : Model V θ N) (hp : st p ∈ N)
    (hpo : IsCond H p o) {D : ℕ → Set (Finset ℕ) → Prop}
    (hD : DefinablePred V (fun ρ ↦ D (de ℕ (ρ 0)) (rd (Finset ℕ) (ρ 1))))
    (h : ∀ r t j, st r ∈ N → IsCond H r t → r ⊆ p → st (StepsInto H N (D j) r t) ∈ H) :
    ∃ q, Real V q ∧ IsCond H q o ∧ q ⊆ p ∧ ∀ c u, IsCond H c u → c ⊆ q → ∀ j,
      ∃ t ∈ c, ∃ d s, st d ∈ N ∧ IsCond H d s ∧ Ext s t ∧ D j d ∧ above t c ⊆ d := by
  classical
  have hNV := hm.elem.1
  have hpV : Real V p := hm.trans hp
  -- the conditions contained in `p`
  let W := ZFSet.sep (fun y ↦ y ⊆ st p) (conds V H)
  have hpV' : st p ∈ V := hpV
  have hCV : W ∈ V := sep_mem_of_definable (by zfdef) (conds_mem hH.mem)
  obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hp hm.elem.2.1
  have hfun := isFunction_of_isFunc hfs.1
  have hpC {r : Set (Finset ℕ)} {t : Finset ℕ} (hr : Real V r) (hrt : IsCond H r t) (hrp : r ⊆ p) :
      st r ∈ W := ZFSet.mem_sep.mpr ⟨mem_conds.mpr ⟨r, t, hr, hrt, rfl⟩, st_subset_st.mpr hrp⟩
  -- the conditions of the submodel
  let e (k : ℕ) : Set (Finset ℕ) := {s | ∃ y ∈ N, ZFSet.pair (en k) y ∈ f ∧
    (y ∈ W ∧ s ∈ rd (Finset ℕ) y ∨ y ∉ W ∧ s ∈ p)}
  have hval (k : ℕ) : ∃ y ∈ N, ZFSet.pair (en k) y ∈ f := by
    obtain ⟨y, hy, -⟩ := hfs.1.2 _ (en_mem_omega k)
    exact ⟨y, (ZFSet.pair_mem_prod.mp (hfs.1.1 hy)).2, hy⟩
  have hek {k : ℕ} {y : ZFSet.{u}} (hy : ZFSet.pair (en k) y ∈ f) (hyN : y ∈ N) :
      e k = if y ∈ W then rd (Finset ℕ) y else p := by
    ext s
    constructor
    · rintro ⟨z, hz, hzf, h⟩
      obtain rfl := hfun.2 _ _ _ hzf hy
      split_ifs with hc <;> tauto
    · intro h
      refine ⟨y, hyN, hy, ?_⟩
      split_ifs at h with hc
      exacts [.inl ⟨hc, h⟩, .inr ⟨hc, h⟩]
  have heN (k : ℕ) : st (e k) ∈ N ∧ e k ⊆ p ∧ ∃ t, IsCond H (e k) t := by
    obtain ⟨y, hyN, hy⟩ := hval k
    rw [hek hy hyN]
    split_ifs with hc
    · obtain ⟨hc, hyp⟩ := ZFSet.mem_sep.mp hc
      obtain ⟨r, t, -, hrt, rfl⟩ := mem_conds.mp hc
      rw [rd_st]
      exact ⟨hyN, st_subset_st.mp hyp, t, hrt⟩
    · exact ⟨hp, subset_rfl, o, hpo⟩
  have hes {r : Set (Finset ℕ)} {t : Finset ℕ} (hr : st r ∈ N) (hrt : IsCond H r t)
      (hrp : r ⊆ p) : ∃ k, e k = r := by
    obtain ⟨n, hn, hnr⟩ := hfs.2 _ hr
    rw [← en_de (α := ℕ) hn] at hnr
    refine ⟨de ℕ n, (hek hnr hr).trans ?_⟩
    rw [ite_eq_left (hpC (hm.trans hr) hrt hrp), rd_st]
  have he : STerm V (fun ρ ↦ e (de ℕ (ρ 0))) := by
    have h1 : DefTerm V (fun ρ ↦ en.{u} (de ℕ (ρ 2))) := by
      have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) = de ℕ (ρ 3)) :=
        (Term.ofDef (.var 0)).eq (.ofDef (.var 3))
      refine ⟨fun ρ _ ↦ trans omega_mem (en_mem_omega _), ?_⟩
      have h3 : DefinablePred V (fun ρ ↦ ρ 0 ∈ (ZFSet.omega : ZFSet.{u}) ∧
        de ℕ (ρ 0) = de ℕ (ρ 3)) := by zfdef [h2]
      refine h3.of_iff fun ρ _ ↦ ⟨fun ⟨h, h'⟩ ↦ ?_, fun h ↦ ?_⟩
      · change ρ 0 = en (de ℕ (ρ 3))
        rw [← h', en_de h]
      · have h : ρ 0 = en (de ℕ (ρ 3)) := h
        rw [h, de_en]
        exact ⟨en_mem_omega _, rfl⟩
    have h2 : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 1) ∈ rd (Finset ℕ) (ρ 0)) :=
      Term.mem (.ofDef (.var 1)) (.ofDef (.var 0))
    have h3 : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 1) ∈ p) :=
      Term.mem (.ofDef (.var 1)) (.const hpV)
    change DefinablePred V (fun ρ ↦ ∃ y ∈ N, ZFSet.pair (en (de ℕ (ρ 1))) y ∈ f ∧
      (y ∈ W ∧ de (Finset ℕ) (ρ 0) ∈ rd (Finset ℕ) y ∨
        y ∉ W ∧ de (Finset ℕ) (ρ 0) ∈ p))
    zfdef [h1, h2, h3]
  have hea {f : (ℕ → ZFSet.{u}) → ℕ} (hf : Term V f) : STerm V (fun ρ ↦ e (f ρ)) :=
    rel2 (R := fun s i ↦ s ∈ e i) he (.ofDef (.var 0)) hf.shift
  choose τ hτc using fun k ↦ (heN k).2.2
  have hτ : Fn V τ := by
    refine (STerm.isCond hH.mem (S := fun ρ ↦ e (de ℕ (ρ 1))) (f := fun ρ ↦ de (Finset ℕ) (ρ 0))
      (hea (.ofDef (.var 1))) (.ofDef (.var 0))).of_iff fun ρ _ ↦ ?_
    exact ⟨fun h ↦ h.stem_unique (hτc _), fun h ↦ h ▸ hτc _⟩
  have hDa {f g : (ℕ → ZFSet.{u}) → ℕ} (hf : Term V f) (hg : Term V g) :
      DefinablePred V (fun ρ ↦ D (f ρ) (e (g ρ))) := by
    have h1 : DefinablePred V (fun ρ ↦ rd (Finset ℕ) (ρ 0) = e (g fun n ↦ ρ (n + 1))) := by
      have := hea hg.shift
      have h2 : STerm V (fun ρ ↦ rd (Finset ℕ) (ρ 0)) := .ofDef (.var 0)
      exact ((h2.subset this).and (this.subset h2)).of_iff fun _ _ ↦ subset_antisymm_iff.symm
    have h2 : DefinablePred V (fun ρ ↦ D (f fun n ↦ ρ (n + 1)) (rd (Finset ℕ) (ρ 0))) := by
      refine (ex_coded (P := fun a ρ ↦ a = f (fun n ↦ ρ (n + 1)) ∧ D a (rd (Finset ℕ) (ρ 0)))
        (.and ((Term.ofDef (.var 0)).eq hf.shift.shift) ?_)).of_iff fun ρ _ ↦
          ⟨fun ⟨_, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, rfl, h⟩⟩
      exact (hD.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
    refine (ex_real (P := fun T ρ ↦ T = e (g ρ) ∧ D (f ρ) T) (h1.and h2)).of_iff fun ρ _ ↦
      ⟨fun ⟨_, _, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, hm.trans (heN _).1, rfl, h⟩⟩
  have hun {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : Term V (fun ρ ↦ (t ρ).unpair) :=
    Term.dec (α := ℕ × ℕ) ht
  have hcnd {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : Term V (fun ρ ↦ cnd (t ρ)) :=
    .fst (hun (.fst (hun ht)))
  have hlev {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : Term V (fun ρ ↦ lev (t ρ)) :=
    .snd (hun (.fst (hun ht)))
  let Q (n k : ℕ) (u : Finset ℕ) : Prop :=
    D (lev n) (e k) ∧ τ k = τ (cnd n) ∪ u ∧ e k ⊆ e (cnd n)
  let C (n : ℕ) : Set (Finset ℕ) := {u ∈ Steps (e (cnd n)) (τ (cnd n)) | ∃ k, Q n k u}
  let R : Set (ℕ × Finset ℕ) :=
    {x | x.2 ∈ C x.1.unpair.1 ∧ x.2.Nonempty ∧ ∀ a ∈ x.2, x.1.unpair.2 ≤ a}
  have hR : Real V R := by
    refine STerm.real (T := R) ?_
    have h1 : Term V (fun ρ ↦ (de (ℕ × Finset ℕ) (ρ 0)).1) := .fst (.ofDef (.var 0))
    have h2 : Term V (fun ρ ↦ (de (ℕ × Finset ℕ) (ρ 0)).2) := .snd (.ofDef (.var 0))
    have h3 : Term V (fun ρ ↦ cnd (de (ℕ × Finset ℕ) (ρ 0)).1.unpair.1) := hcnd (.fst (hun h1))
    refine .and (.and (h2.mem (.steps (hea h3) (hτ.app h3))) (ex_coded (.and
      (hDa (hlev (.fst (hun h1.shift))) (.ofDef (.var 0))) (.and
        ((hτ.app (.ofDef (.var 0))).eq (.union (hτ.app h3.shift) h2.shift))
        ((hea (.ofDef (.var 0))).subset (hea h3.shift)))))) (.and h2.finNonempty (all_coded
          (.imp (Term.finMem (.ofDef (.var 0)) h2.shift)
            (Term.le (.snd (hun h1.shift)) (.ofDef (.var 0))))))
  obtain ⟨v, hv, hvR⟩ := hH.choose hR fun k ↦ by
    refine hH.tail (B := C k.unpair.1) (hH.up (h _ _ (lev k.unpair.1) (heN (cnd k.unpair.1)).1
      (hτc _) (heN _).2.1) ?_ ?_) k.unpair.2
    · refine STerm.real (T := C _) (.and (Term.mem (.ofDef (.var 0)) (.steps (.const
        (hm.trans (heN _).1)) (.const _))) (ex_coded (.and (hDa (.const _) (.ofDef (.var 0)))
          (.and ((hτ.app (.ofDef (.var 0))).eq (.union (.const _) (.ofDef (.var 1))))
            ((hea (.ofDef (.var 0))).subset (.const (hm.trans (heN _).1)))))))
    · rintro u ⟨hu, d, hd, hdu, hdr, hDd⟩
      obtain ⟨k', rfl⟩ := hes hd hdu (hdr.trans (heN _).2.1)
      exact ⟨hu, k', hDd, (hτc k').stem_unique hdu, hdr⟩
  obtain ⟨k₀, hk₀⟩ := hes hp hpo subset_rfl
  have hφ : Fn V (fun x : ℕ × ℕ ↦ Nat.pair x.1 x.2) :=
    .natPair (.fst (.ofDef (.var 0))) (.snd (.ofDef (.var 0)))
  obtain ⟨q, hq, hqo, hqe, h'⟩ := exists_fusion hH he hτ hτc hv hφ
    (D := fun n _ k ↦ D (lev n) (e k)) (hDa (hlev (.ofDef (.var 0))) (.ofDef (.var 2)))
    (fun n b ↦ by
      obtain ⟨⟨h1, k, hk⟩, -, h3⟩ := hvR (Nat.pair n b) n.unpair.2
      simp only [Nat.unpair_pair] at h1 hk h3
      exact ⟨h1, h3, k, hk⟩) k₀
  rw [hk₀] at hqe
  have ho : τ k₀ = o := (hk₀ ▸ hτc k₀).stem_unique hpo
  refine ⟨q, hq, ho ▸ hqo, hqe, fun c u hcu hcq j ↦ ?_⟩
  obtain ⟨t, ht, k, n, -, rfl, hDk, hkt, hle⟩ := h' c u hcu hcq j
  exact ⟨t, ht, e k, τ k, (heN k).1, hτc k, hkt, hDk, hle⟩

/-- The set of the steps into the submodel belongs to the model. -/
theorem real_stepsInto (hH : H ∈ V) (hN : N ∈ V) (hr : Real V r) {D : Set (Finset ℕ) → Prop}
    (hD : DefinablePred V (fun ρ ↦ D (rd (Finset ℕ) (ρ 0)))) :
    Real V (StepsInto H N D r t) := by
  refine STerm.real (T := StepsInto H N D r t) (.and (Term.mem (.ofDef (.var 0))
    (.steps (.const hr) (.const t))) ?_)
  have hC := conds_mem hH
  have h1 : DefinablePred V (fun ρ ↦ IsCond H (rd (Finset ℕ) (ρ 0)) (t ∪ de (Finset ℕ) (ρ 1))) :=
    STerm.isCond hH (.ofDef (.var 0)) (.union (.const t) (.ofDef (.var 1)))
  have h2 : DefinablePred V (fun ρ ↦ rd (Finset ℕ) (ρ 0) ⊆ r) :=
    STerm.subset (.ofDef (.var 0)) (.const hr)
  have h : DefinablePred V (fun ρ ↦ ∃ y ∈ N, y ∈ conds V H ∧
      IsCond H (rd (Finset ℕ) y) (t ∪ de (Finset ℕ) (ρ 0)) ∧ rd (Finset ℕ) y ⊆ r ∧
        D (rd (Finset ℕ) y)) := by
    zfdef [h1, h2, hD]
  refine h.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨y, hy, hyC, h⟩
    obtain ⟨d, w, -, -, rfl⟩ := mem_conds.mp hyC
    rw [rd_st] at h
    exact ⟨d, hy, h⟩
  · rintro ⟨d, hd, h1, h2⟩
    exact ⟨st d, hd, mem_conds.mpr ⟨d, _, trans hN hd, h1, rfl⟩, by rw [rd_st]; exact ⟨h1, h2⟩⟩

/-! ### Properness -/

/-- The conditions contained in a member of `E`. -/
def Under (E : ZFSet.{u}) (d : Set (Finset ℕ)) : Prop := ∃ y ∈ E, d ⊆ rd (Finset ℕ) y

/-- Being contained in a member of `E` is definable. -/
theorem definable_under : DefinablePred V (fun ρ ↦ Under (ρ 0) (rd (Finset ℕ) (ρ 1))) := by
  have h : DefinablePred V (fun ρ ↦ rd (Finset ℕ) (ρ 2) ⊆ rd (Finset ℕ) (ρ 0)) :=
    STerm.subset (.ofDef (.var 2)) (.ofDef (.var 0))
  unfold Under
  zfdef [h]

/-- Submodels containing a suitable parameter reflect the conditions contained in a given one with
a given stem and a property depending on a member of a set. -/
theorem ev_pick_cond (hH : H ∈ V) {W : ZFSet.{u}} (hW : W ∈ V)
    {R : ZFSet.{u} → Set (Finset ℕ) → Prop}
    (hR : DefinablePred V (fun ρ ↦ R (ρ 0) (rd (Finset ℕ) (ρ 1)))) :
    Ev V (fun N ↦ ∀ a ∈ N, a ∈ W → ∀ r t, st r ∈ N →
      (∃ d, Real V d ∧ IsCond H d t ∧ d ⊆ r ∧ R a d) →
        ∃ d, st d ∈ N ∧ IsCond H d t ∧ d ⊆ r ∧ R a d) := by
  have hO := powersetIn_mem (M := V) omega_mem
  have h1 : DefinablePred V (fun ρ ↦ IsCond H (rd (Finset ℕ) (ρ 0)) (de (Finset ℕ) (ρ 3)) ∧
      rd (Finset ℕ) (ρ 0) ⊆ rd (Finset ℕ) (ρ 2) ∧ R (ρ 1) (rd (Finset ℕ) (ρ 0))) :=
    .and (STerm.isCond hH (.ofDef (.var 0)) (.ofDef (.var 3))) (.and
      (STerm.subset (.ofDef (.var 0)) (.ofDef (.var 2)))
      ((hR.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl))
  obtain ⟨T, hT, h⟩ := code_sections (V := V) (domains := [W, powersetIn V ZFSet.omega,
    ZFSet.omega]) hO (by simp [hO, omega_mem, hW]) h1
  refine ⟨T, hT, fun θ N hm hN a ha haW r t hr ⟨d, hd, hdt⟩ ↦ ?_⟩
  have ht : en t ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hN⟩ (en_mem_omega t)
  have := h θ N hm hN [a, st r, en t] (.cons ⟨ha, haW⟩ (.cons ⟨hr, (mem_powersetIn omega_mem).mpr
    ⟨hm.trans hr, st_subset r⟩⟩ (.cons ⟨ht, en_mem_omega t⟩ .nil)))
  obtain ⟨y, hyN, hy⟩ := hm.pick this ⟨st d, by
    rw [ZFSet.mem_sep, mem_powersetIn omega_mem]
    refine ⟨⟨hd, st_subset d⟩, ?_⟩
    change IsCond H (rd _ (st d)) (de (Finset ℕ) (en t)) ∧ rd _ (st d) ⊆ rd _ (st r) ∧
      R a (rd _ (st d))
    rwa [rd_st, rd_st, de_en]⟩
  obtain ⟨hyO, hy⟩ := ZFSet.mem_sep.mp hy
  change IsCond H (rd _ y) (de (Finset ℕ) (en t)) ∧ rd _ y ⊆ rd _ (st r) ∧ R a (rd _ y) at hy
  rw [rd_st, de_en] at hy
  exact ⟨rd _ y, by rwa [st_rd ((mem_powersetIn omega_mem).mp hyO).2], hy⟩

/-- **Properness.** The forcing with trees of finite sets relative to a merging family is
proper. -/
theorem poset_isProper (hH : Merging V H) : IsProperIn V (poset hH) := by
  have hPV := (poset hH).P_mem
  obtain ⟨c, hc, hpick⟩ := ev_pick_cond hH.mem (powersetIn_mem hPV) (R := Under) definable_under
  refine isProperIn_of_param hc fun θ N hm hPN hlN hcN x hx hxN ↦ ?_
  specialize hpick θ N hm hcN
  have hNV := hm.elem.1
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_poset.mp hx
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hxN hm.elem.2.1
  have hfun := isFunction_of_isFunc hen.1
  let Dense (E : ZFSet.{u}) : Prop := E ⊆ conds V H ∧ ∀ x ∈ conds V H, ∃ y ∈ E, y ⊆ x
  let D (j : ℕ) (d : Set (Finset ℕ)) : Prop := ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ E ∈ N,
    de ℕ n = j → ZFSet.pair n E ∈ e → Dense E → Under E d
  have hCV := conds_mem hH.mem
  have hD : DefinablePred V (fun ρ ↦ D (de ℕ (ρ 0)) (rd (Finset ℕ) (ρ 1))) := by
    have h1 : DefinablePred V (fun ρ ↦ Under (ρ 0) (rd (Finset ℕ) (ρ 3))) :=
      (definable_under.reindex (fun | 0 => 0 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) = de ℕ (ρ 2)) :=
      (Term.ofDef (.var 1)).eq (.ofDef (.var 2))
    zfdef [h1, h2]
  obtain ⟨q, hq, hqo, hqp, h⟩ := exists_fusion_model hH hm hxN hpo hD fun r t j hr hrt _ ↦ by
    have hrV : Real V r := hm.trans hr
    by_cases hj : ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ E ∈ N, de ℕ n = j ∧ ZFSet.pair n E ∈ e ∧
        Dense E
    · obtain ⟨n, hn, E, hE, hnj, hnE, hEd⟩ := hj
      have hDj (d : Set (Finset ℕ)) : D j d ↔ Under E d := by
        refine ⟨fun h ↦ h n hn E hE hnj hnE hEd, fun h n' hn' E' hE' hj' hnE' _ ↦ ?_⟩
        obtain rfl : n' = n := by
          rw [← en_de (α := ℕ) hn, ← en_de (α := ℕ) hn', hnj, hj']
        rwa [hfun.2 _ _ _ hnE' hnE]
      have hEV : E ∈ V := hm.trans hE
      have hopen : IsOpenSet V H (Under E) := ⟨by
        have h1 : DefinablePred V (fun ρ ↦ rd (Finset ℕ) (ρ 1) ⊆ rd (Finset ℕ) (ρ 0)) :=
          STerm.subset (.ofDef (.var 1)) (.ofDef (.var 0))
        unfold Under
        zfdef [h1], fun q r _ ⟨y, hy, h⟩ hrq _ _ ↦ ⟨y, hy, hrq.trans h⟩⟩
      have hdense : DenseBelow V H (Under E) r := fun q u hq hqu _ ↦ by
        obtain ⟨y, hy, hyq⟩ := hEd.2 _ (mem_conds.mpr ⟨q, u, hq, hqu, rfl⟩)
        obtain ⟨d, w, hd, hdw, rfl⟩ := mem_conds.mp (hEd.1 hy)
        exact ⟨d, w, hd, hdw, st_subset_st.mp hyq, _, hy, by rw [rd_st]⟩
      have hnear := hH.near hrV hrt hopen hdense hrt.stem
      suffices StepsInto H N (D j) r t = Near V H (Under E) r t by rwa [this]
      ext u
      refine and_congr_right fun _ ↦ ⟨fun ⟨d, hd, h1, h2, h3⟩ ↦ ⟨d, hm.trans hd, h1, h2,
        (hDj d).mp h3⟩, fun ⟨d, hd, h1, h2, h3⟩ ↦ ?_⟩
      obtain ⟨d', hd', h1, h2, h3⟩ := hpick E hE ((mem_powersetIn hPV).mpr ⟨hEV, hEd.1⟩) r _ hr
        ⟨d, hd, h1, h2, h3⟩
      exact ⟨d', hd', h1, h2, (hDj d').mpr h3⟩
    · -- a number without a dense set gives no task
      push Not at hj
      have hDj (d : Set (Finset ℕ)) : D j d := fun n hn E hE h1 h2 h3 ↦
        (hj n hn E hE h1 h2 h3).elim
      obtain ⟨n, hn, hnP⟩ := hen.2 _ hPN
      have hsteps := hrt.steps t hrt.stem
      suffices StepsInto H N (D j) r t = Steps r t by rwa [this]
      refine Set.ext fun u ↦ ⟨fun h ↦ h.1, fun hu ↦ ⟨hu, ?_⟩⟩
      obtain ⟨d, hd, h1, h2, -⟩ := hpick _ hPN ((mem_powersetIn hPV).mpr ⟨hPV, fun _ h ↦ h⟩) r
        (t ∪ u) hr ⟨above (t ∪ u) r, STerm.real (T := above _ r) (.above (.const _) (.const hrV)),
          hrt.above hu.2.2, above_subset, _, mem_conds.mpr ⟨r, t, hrV, hrt, rfl⟩, by
            rw [rd_st]; exact above_subset⟩
      exact ⟨d, hd, h1, h2, hDj d⟩
  refine ⟨_, st_mem hq hqo, st_le hq hp hqo hpo hqp, st_mem hq hqo, fun E hE hEP hEd x hx ↦ ?_⟩
  obtain ⟨hx, -, hxq⟩ := le_iff.mp hx
  obtain ⟨c, u, hc, hcu, rfl⟩ := mem_poset.mp hx
  obtain ⟨n, hn, hnE⟩ := hen.2 E hE
  obtain ⟨t, ht, d, s, hd, hds, hst, hDd, hle⟩ := h c u hcu (st_subset_st.mp hxq) (de ℕ n)
  obtain ⟨y, hy, hdy⟩ := hDd n hn E hE rfl hnE ⟨hEP, fun x hx ↦ by
    obtain ⟨y, hy, h⟩ := hEd x hx
    exact ⟨y, hy, (le_iff.mp h).2.2⟩⟩
  have hin : ZFSet.sep (fun y ↦ ZFSet.pair (st d) y ∈ (poset hH).le) E ∈ N :=
    hm.section_mem hE hlN hd
  obtain ⟨b, v, hb, hbv, rfl⟩ := mem_poset.mp (hEP hy)
  rw [rd_st] at hdy
  obtain ⟨y, hyN, hy'⟩ := hm.pick hin ⟨st b, ZFSet.mem_sep.mpr
    ⟨hy, st_le (hm.trans hd) hb hds hbv hdy⟩⟩
  obtain ⟨hy, hdy⟩ := ZFSet.mem_sep.mp hy'
  have hcV : Real V (above t c) := STerm.real (T := above t c) (.above (.const _) (.const hc))
  exact ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyN⟩, _, st_mem hcV (hcu.above ht),
    st_le hcV hc (hcu.above ht) hcu above_subset,
    (st_le hcV (hm.trans hd) (hcu.above ht) hds hle).trans hdy⟩

end TopologyByExample.Forcing.MergeTree
