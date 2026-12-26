/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Poset
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FilterMiller.Decide
import TopologyByExample.Forcing.FilterMiller.Proper
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.TreePoset.Model
import all TopologyByExample.Forcing.ProperModels.BigFamilyRows

/-!
# The forcing with big families keeps escapes

Let the rows of a relation on the natural numbers have at most two members, and let a condition
force a named set to meet all rows. By pure decision, for each row some extension with the same stem
forces a member of the row into the named set. So for a condition in a countable elementary submodel
the set of the numbers which are forced in by some extension with the same stem belongs to the
submodel and meets all rows. Hence it contains a member of each set `H` which meets all such sets of
the submodel. A skeleton with parts from the submodel treats all names and all dense sets in the
submodel at once. So the forcing preserves the rows given by two injections with disjoint ranges.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit PartitionForcing RowHitting ProperPreservation
open LaverHitting (choices)
open TrivialInPowerRows (Digits KeepsEscape)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N T H i j e : ZFSet.{u}} {p q d : Pre}
  {o s t u : Finset ℕ}

/-- The conditions which `T` relates to `i` are predense below the pair `d`. -/
private def Puts (V : Set ZFSet.{u}) (T i : ZFSet.{u}) (d : Pre) : Prop :=
  ∀ r, RealP V r → (∃ u, Cond r u) → Below' r d → ∃ a, RealP V a ∧ ZFSet.pair (cd a) i ∈ T ∧
    ∃ w, RealP V w ∧ (∃ u, Cond w u) ∧ Below' w r ∧ Below' w a

omit [TransitiveModel V] in
private theorem Puts.mono (h : Puts V T i p) (hq : Below' q p) : Puts V T i q :=
  fun r hr hru hrq ↦ h r hr hru (hrq.trans hq)

private theorem def_puts : DefinablePred V (fun ρ ↦ Puts V (ρ 0) (ρ 1) (dp (ρ 2))) := by
  have h1 : DefinablePred V (fun ρ ↦ ZFSet.pair (cd (dp (ρ 0))) (ρ 3) ∈ ρ 2) := by
    have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
    zfdef [hc]
  unfold Puts
  pdef [h1]

private theorem forced_puts (hT : T ∈ V) (hi : i ∈ V) : Forced V (fun _ ↦ Puts V T i) where
  defn := ((def_puts.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).spec hT |>.spec hi).of_iff
    fun _ _ ↦ Iff.rfl
  mono _ _ _ h hq := h.mono hq
  dense _ _ h r hr hru hrp := by
    obtain ⟨u, hru⟩ := hru
    obtain ⟨d, t, hd, hdt, hdr, h⟩ := h r u hr hru hrp
    obtain ⟨a, ha, hai, w, hw, hwu, hwd, hwa⟩ := h d hd ⟨t, hdt⟩ (.refl d)
    exact ⟨a, ha, hai, w, hw, hwu, hwd.trans hdr, hwa⟩

/-- Pure decision for a row with two members. -/
private theorem exists_puts {c₀ c₁ : ZFSet.{u}} (hc : Digits c₀ c₁) (hTV : T ∈ V)
    (hT : Table V (c₀ ∪ c₁) T) (hp : RealP V p) (hpo : Cond p o) (hj : j ∈ ZFSet.omega) :
    ∃ i ∈ ZFSet.omega, ZFSet.pair j i ∈ c₀ ∪ c₁ ∧
      ∃ d, RealP V d ∧ Cond d o ∧ Below' d p ∧ Puts V T i d := by
  obtain ⟨i₀, h0, hu0⟩ := hc.zero.1.2 j hj
  obtain ⟨i₁, h1, hu1⟩ := hc.one.1.2 j hj
  have hi0 := (ZFSet.pair_mem_prod.mp (hc.zero.1.1 h0)).2
  have hi1 := (ZFSet.pair_mem_prod.mp (hc.one.1.1 h1)).2
  obtain ⟨d, hd, hdo, hdp, h⟩ := exists_pure (forced_puts hTV (trans omega_mem hi0))
    (forced_puts hTV (trans omega_mem hi1)) (fun _ q s hq hqs ↦ by
      obtain ⟨i, -, hji, a, -, haq, hai⟩ := hT.2 _ (cd_mem_P hq hqs) j hj
      obtain ⟨d, t, -, hd, -, hdt, -, rfl, hdq⟩ := le_cd_iff.mp haq
      have hP : Puts V T i d := fun r hr hru hrd ↦
        ⟨d, hd, hai, r, hr, hru, .refl r, hrd⟩
      refine ⟨d, t, hd, hdt, hdq, ?_⟩
      rcases ZFSet.mem_union.mp hji with h | h
      · exact .inl (hu0 _ h ▸ hP)
      · exact .inr (hu1 _ h ▸ hP)) 0 hp hpo
  rcases h with h | h
  · exact ⟨i₀, hi0, ZFSet.mem_union.mpr (.inl h0), d, hd, hdo, hdp, h⟩
  · exact ⟨i₁, hi1, ZFSet.mem_union.mpr (.inr h1), d, hd, hdo, hdp, h⟩

/-- Submodels with a suitable parameter contain extensions with the same stem which force a given
number into the named set. -/
private theorem ev_puts : Ev V (fun N ↦ ∀ T ∈ N, T ∈ tables V → ∀ i ∈ N, i ∈ ZFSet.omega →
    ∀ p t, cd p ∈ N → (∃ d, RealP V d ∧ Cond d t ∧ Below' d p ∧ Puts V T i d) →
      ∃ d, cd d ∈ N ∧ Cond d t ∧ Below' d p ∧ Puts V T i d) := by
  have hW : ZFSet.prod (tables V) ZFSet.omega ∈ V := prod_mem tables_mem omega_mem
  have h1 : DefinablePred V (fun ρ ↦ ∃ T ∈ tables V, ∃ i ∈ (ZFSet.omega : ZFSet.{u}),
      ρ 0 = ZFSet.pair T i ∧ Puts V T i (dp (ρ 3))) := by
    have hT := tables_mem (V := V)
    have h2 : DefinablePred V (fun ρ ↦ Puts V (ρ 1) (ρ 0) (dp (ρ 5))) :=
      (def_puts.reindex (fun | 0 => 1 | 1 => 0 | _ => 5)).of_iff fun _ _ ↦ Iff.rfl
    zfdef [h2]
  refine (ev_pick hW (R := fun x p t d ↦ (Cond d t ∧ Below' d p) ∧ ∃ T ∈ tables V,
    ∃ i ∈ (ZFSet.omega : ZFSet.{u}), x = ZFSet.pair T i ∧ Puts V T i d)
      (.and (by pdef) h1)).mono fun θ N hm h T hT hT' i hi hiω p t hp hd ↦ ?_
  obtain ⟨d, hd, ⟨h1, h2⟩, T', -, i', -, he, h3⟩ := h _ (hm.pair hT hi)
    (ZFSet.pair_mem_prod.mpr ⟨hT', hiω⟩) p t hp
      (hd.imp fun d ⟨h, h1, h2, h3⟩ ↦ ⟨h, ⟨h1, h2⟩, T, hT', i, hiω, rfl, h3⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨d, hd, h1, h2, h3⟩

/-- Submodels with a suitable parameter contain the sets of numbers which are forced into the named
set by extensions with the same stem. -/
private theorem ev_putNumbers : Ev V (fun N ↦ ∀ T ∈ N, T ∈ tables V → ∀ p t, cd p ∈ N →
    ZFSet.sep (fun i ↦ ∃ d, RealP V d ∧ Cond d t ∧ Below' d p ∧ Puts V T i d) ZFSet.omega ∈ N) := by
  have hF := finSeqs_omega_mem (N := V)
  have h2 : DefinablePred V (fun ρ ↦ Puts V (ρ 2) (ρ 1) (dp (ρ 0))) :=
    (def_puts.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨c, hc, h⟩ := code_sections (V := V) (domains := [tables V,
    powersetIn V (finSeqs ZFSet.omega), ZFSet.omega]) omega_mem (by
      simp [powersetIn_mem hF, omega_mem, tables_mem]) (R := fun ν ↦ ∃ d, RealP V d ∧
        Cond d (de (Finset ℕ) (ν 3)) ∧ Below' d (dp (ν 2)) ∧ Puts V (ν 1) (ν 0) d)
      (by pdef [h2])
  refine ⟨c, hc, fun θ N hm hN T hT hT' p t hp ↦ ?_⟩
  have := h θ N hm hN [T, cd p, en t] (.cons ⟨hT, hT'⟩ (.cons ⟨hp,
    (mem_powersetIn hF).mpr ⟨hm.trans hp, cd_subset p⟩⟩ (.cons ⟨hm.countable_subset
      (hm.omega_mem hT) isCountableIn_omega (en_mem_omega t), en_mem_omega t⟩ .nil)))
  convert this using 1
  ext x
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ exists_congr fun d ↦ and_congr_right fun _ ↦ ?_
  change _ ↔ Cond d (de (Finset ℕ) (en t)) ∧ Below' d (dp (cd p)) ∧ Puts V T x d
  rw [dp_cd, de_en]

/-- For each condition in a suitable submodel there is an extension whose further extensions treat
all dense sets and all tables of the submodel. -/
private theorem exists_treated {θ : ZFSet.{u}} {c₀ c₁ : ZFSet.{u}} (hc : Digits c₀ c₁)
    (hm : Model V θ N) (hPN : (fmPoset V).P ∈ N) (hlN : (fmPoset V).le ∈ N) (heN : c₀ ∪ c₁ ∈ N)
    (hcl : Closed V N)
    (hinto : ∀ E ∈ N, E ∈ powersetIn V (fmPoset V).P → ∀ p t, cd p ∈ N →
      (∃ d, RealP V d ∧ Into V E p t d) → ∃ d, cd d ∈ N ∧ Into V E p t d)
    (h1 : ∀ T ∈ N, T ∈ tables V → ∀ i ∈ N, i ∈ ZFSet.omega →
      ∀ p t, cd p ∈ N → (∃ d, RealP V d ∧ Cond d t ∧ Below' d p ∧ Puts V T i d) →
        ∃ d, cd d ∈ N ∧ Cond d t ∧ Below' d p ∧ Puts V T i d)
    (h2 : ∀ T ∈ N, T ∈ tables V → ∀ p t, cd p ∈ N →
      ZFSet.sep (fun i ↦ ∃ d, RealP V d ∧ Cond d t ∧ Below' d p ∧ Puts V T i d) ZFSet.omega ∈ N)
    (hHV : H ∈ V) (hit : ∀ W ∈ N, MeetsSet (c₀ ∪ c₁) W → ∃ i ∈ W, i ∈ H)
    (hxN : cd p ∈ N) (hpo : Cond p o) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ ∀ r u, RealP V r → Cond r u → Below' r q →
      (∀ E ∈ N, E ⊆ (fmPoset V).P → (fmPoset V).IsDense E →
        ∃ y ∈ E, y ∈ N ∧ (fmPoset V).Compat (cd r) y) ∧
      ∀ T ∈ N, Table V (c₀ ∪ c₁) T → ∃ i ∈ H, ∃ a ∈ (fmPoset V).P, ZFSet.pair a i ∈ T ∧
        (fmPoset V).Compat (cd r) a := by
  have hNV := hm.elem.1
  have hP := (fmPoset V).P_mem
  have hle := definable_le (fmPoset V)
  have heV := hm.trans heN
  have hωN := hm.omega_mem hxN
  have hωs := hm.countable_subset hωN isCountableIn_omega
  have hpr : ZFSet.prod (fmPoset V).P ZFSet.omega ∈ V := prod_mem hP omega_mem
  obtain ⟨ε, hε, hεs⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hxN hm.elem.2.1
  -- the dense sets of the submodel, and all conditions in place of the other members
  let Dense (E : ZFSet.{u}) : Prop := E ⊆ (fmPoset V).P ∧ ∀ x ∈ (fmPoset V).P, ∃ y ∈ E,
    (fmPoset V).Le y x
  let D (j : ℕ) (d : Pre) : Prop := ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ E ∈ N,
    de ℕ n + 1 = j → ZFSet.pair n E ∈ ε → Dense E → ∃ x ∈ E, (fmPoset V).Le (cd d) x
  let R (j : ℕ) (d : Pre) : Prop := D j d ∧ ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ T ∈ N,
    de ℕ n + 1 = j → ZFSet.pair n T ∈ ε → Table V (c₀ ∪ c₁) T → ∃ i ∈ H, Puts V T i d
  have hD : DefNP V D := by
    have h1 : DefTerm V (fun ρ ↦ cd (dp (ρ 4))) := .cd (.dp (.var 4))
    have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) + 1 = de ℕ (ρ 2)) := by rdef
    unfold DefNP
    zfdef [hle, h1, h2]
  have hR : DefNP V R := by
    refine hD.and ?_
    have h1 : Definable1 V (Table V (c₀ ∪ c₁)) := by
      unfold Table SetTable
      zfdef [hle]
    have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) + 1 = de ℕ (ρ 2)) := by rdef
    have h3 : DefinablePred V (fun ρ ↦ Puts V (ρ 1) (ρ 0) (dp (ρ 4))) :=
      (def_puts.reindex (fun | 0 => 1 | 1 => 0 | _ => 4)).of_iff fun _ _ ↦ Iff.rfl
    zfdef [h1, h2, h3]
  have huε {n E E' : ZFSet.{u}} (h : ZFSet.pair n E ∈ ε) (h' : ZFSet.pair n E' ∈ ε) : E = E' :=
    (isFunction_of_isFunc hεs.1).2 _ _ _ h h'
  have hnn {n n' : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hn' : n' ∈ ZFSet.omega) {j : ℕ}
      (h : de ℕ n + 1 = j) (h' : de ℕ n' + 1 = j) : n' = n := by
    rw [← en_de (α := ℕ) hn, ← en_de (α := ℕ) hn', show de ℕ n' = de ℕ n by omega]
  -- each set is given by one member of the submodel
  have huniq (j : ℕ) : ∃ E ∈ N, Dense E ∧ ∀ d o, RealP V d → Cond d o → (D j d ↔ ∃ x ∈ E,
      (fmPoset V).Le (cd d) x) := by
    by_cases h : ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ E ∈ N, de ℕ n + 1 = j ∧
        ZFSet.pair n E ∈ ε ∧ Dense E
    · obtain ⟨n, hn, E, hE, hnj, hnE, hEd⟩ := h
      refine ⟨E, hE, hEd, fun d o _ _ ↦ ⟨fun h ↦ h n hn E hE hnj hnE hEd, ?_⟩⟩
      intro h n' hn' E' hE' hj' hnE' _
      obtain rfl := hnn hn hn' hnj hj'
      rwa [huε hnE' hnE]
    · push Not at h
      refine ⟨_, hPN, ⟨fun _ h ↦ h, fun x hx ↦ ⟨x, hx, .refl hx⟩⟩, fun d o hd ho ↦
        ⟨fun _ ↦ ⟨_, cd_mem_P hd ho, .refl (cd_mem_P hd ho)⟩, fun _ n hn E hE h1 h2 h3 ↦
          (h n hn E hE h1 h2 h3).elim⟩⟩
  have hDm {j : ℕ} {d d' : Pre} {o o' : Finset ℕ} (h : D j d) (hd : RealP V d) (hdo : Cond d o)
      (hd' : RealP V d') (hdo' : Cond d' o') (hdd : Below' d' d) : D j d' := by
    obtain ⟨E, hE, hEd, hi⟩ := huniq j
    obtain ⟨x, hx, hle'⟩ := (hi d o hd hdo).mp h
    exact (hi _ o' hd' hdo').mpr ⟨x, hx, (cd_le hd' hd hdo' hdo hdd).trans hle'⟩
  have href : Reflects V N D R := fun j t p' hp' ⟨d, hd, hDd, hdt, hle'⟩ ↦ by
    obtain ⟨E, hE, hEd, hi⟩ := huniq j
    obtain ⟨d', hd', h3, h4, h5⟩ := hinto E hE ((mem_powersetIn hP).mpr ⟨hm.trans hE, hEd.1⟩) p' t
      hp' ⟨d, hd, (hi d t hd hdt).mp hDd, hdt, hle'⟩
    have hDd' : D j d' := (hi d' t (hcl.real hd') h4).mpr h3
    by_cases h : ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ T ∈ N, de ℕ n + 1 = j ∧
        ZFSet.pair n T ∈ ε ∧ Table V (c₀ ∪ c₁) T
    · obtain ⟨n, hn, T, hT, hnj, hnT, hTt⟩ := h
      have hTt' : T ∈ tables V := (mem_powersetIn hpr).mpr ⟨hm.trans hT, hTt.1⟩
      obtain ⟨i, hi, hiH⟩ := hit _ (h2 T hT hTt' d' t hd') ⟨ZFSet.sep_subset, fun m hm' ↦ by
        obtain ⟨i, hi, hmi, h⟩ := exists_puts hc (hm.trans hT) hTt (hcl.real hd') h4 hm'
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩, hmi⟩⟩
      obtain ⟨hi, hex⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨b, hb, hbt, hbd, hbi⟩ := h1 T hT hTt' i (hωs hi) hi d' t hd' hex
      refine ⟨b, hb, ⟨hDm hDd' (hcl.real hd') h4 (hcl.real hb) hbt hbd,
        fun n' hn' T' _ hj' hnT' _ ↦ ⟨i, hiH, ?_⟩⟩, hbt, hbd.trans h5⟩
      obtain rfl := hnn hn hn' hnj hj'
      rwa [huε hnT' hnT]
    · push Not at h
      exact ⟨d', hd', ⟨hDd', fun n hn T hT h6 h7 h8 ↦ (h n hn T hT h6 h7 h8).elim⟩, h4, h5⟩
  obtain ⟨q, hq, hqo, hqp, hqs⟩ := hcl.skeleton hD hR href (fun j d t hd hDd hdt ↦
      hDm hDd hd hdt (hd.above t) (hdt.above hdt.stem) (above_le t d)) hxN hpo
    fun q s j hq hqs _ ↦ by
      obtain ⟨E, hE, hEd, hi⟩ := huniq j
      obtain ⟨y, hy, hyq⟩ := hEd.2 _ (cd_mem_P hq hqs)
      obtain ⟨d, t, -, hd, -, hdt, -, rfl, hdq⟩ := le_cd_iff.mp hyq
      exact ⟨d, t, hd, (hi d t hd hdt).mpr ⟨_, hy, .refl hyq.mem_left⟩, hdt, hdq⟩
  refine ⟨q, hq, hqo, hqp, fun r u hr hru hrq ↦ ⟨fun E hE hEP hEd ↦ ?_, fun T hT hTt ↦ ?_⟩⟩
  · obtain ⟨n, hn, hnE⟩ := hεs.2 E hE
    obtain ⟨t, ht, s, hs, hso, hst, d, hd, hDd, hds, -, hle'⟩ :=
      exists_compat hqs hqo hru hrq (Nat.succ_pos (de ℕ n))
    obtain ⟨y, hy, hdy⟩ := hDd.1 n hn E hE rfl hnE ⟨hEP, fun x hx ↦ hEd x hx⟩
    obtain ⟨y, hyN, hy'⟩ := hm.pick (hm.section_mem hE hlN hd) ⟨y, ZFSet.mem_sep.mpr ⟨hy, hdy⟩⟩
    obtain ⟨hy, hdy⟩ := ZFSet.mem_sep.mp hy'
    refine ⟨y, hy, hyN, _, cd_mem_P (hr.above t) (hru.above ht),
      cd_le (hr.above t) hr (hru.above ht) hru (above_le t r), ?_⟩
    exact (cd_le (hr.above t) (hcl.real hd) (hru.above ht) hds hle').trans hdy
  · obtain ⟨n, hn, hnT⟩ := hεs.2 T hT
    obtain ⟨t, ht, s, hs, hso, hst, d, hd, hDd, hds, -, hle'⟩ :=
      exists_compat hqs hqo hru hrq (Nat.succ_pos (de ℕ n))
    obtain ⟨i, hiH, hi⟩ := hDd.2 n hn T hT rfl hnT hTt
    obtain ⟨a, ha, hai, w, hw, ⟨v, hwv⟩, hwr, hwa⟩ := hi _ (hr.above t) ⟨t, hru.above ht⟩ hle'
    have haP := (ZFSet.pair_mem_prod.mp (hTt.1 hai)).1
    obtain ⟨oa, hao⟩ := exists_cond haP
    exact ⟨i, hiH, _, haP, hai, _, cd_mem_P hw hwv,
      cd_le hw hr hwv hru (hwr.trans (above_le t r)), cd_le hw ha hwv hao hwa⟩

private theorem fmPoset_rows {c₀ c₁ : ZFSet.{u}} (hc : Digits c₀ c₁) :
    RowPreservingFor V (fmPoset V) (c₀ ∪ c₁) := by
  have hprV : ZFSet.prod (fmPoset V).P ZFSet.omega ∈ V := prod_mem (fmPoset V).P_mem omega_mem
  suffices h : RowPreservingOn V (fmPoset V) (c₀ ∪ c₁) ∅ from @h.rowPreservingFor
  obtain ⟨c, hcV, h⟩ := ((ev_puts (V := V)).and ev_putNumbers).and (ev_closed.and ev_into)
  refine ProperIteration.rowPreservingOn_of_param omega_injects hcV
    fun θ N hm hcN hP hle heN _ H hH _ hit x hx hxP ↦ ?_
  obtain ⟨⟨h1, h2⟩, hcl, hinto⟩ := h θ N hm hcN
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hxP
  obtain ⟨q, hq, hqo, hqp, h⟩ := exists_treated hc hm hP hle heN hcl hinto h1 h2 hH hit hx hpo
  have hω := hm.omega_mem hx
  refine ⟨cd q, cd_le hq hp hqo hpo hqp, ⟨cd_mem_P hq hqo, fun E hE hEP hEd v hv ↦ ?_⟩,
    fun D hD hDt v hv ↦ ?_⟩
  · obtain ⟨r, u, -, hr, -, hru, -, rfl, hrq⟩ := le_cd_iff.mp hv
    obtain ⟨y, hy, hyN, hc⟩ := (h r u hr hru hrq).1 E hE hEP hEd
    exact ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyN⟩, hc⟩
  · obtain ⟨r, u, -, hr, -, hru, -, rfl, hrq⟩ := le_cd_iff.mp hv
    have hD' : D ∩ ZFSet.prod (fmPoset V).P ZFSet.omega ∈ N :=
      hm.sep hD (PureDelta0.mem 0 1) [ZFSet.prod (fmPoset V).P ZFSet.omega]
        (by simpa using ProperIteration.prod_mem_submodel hm hP hω) fun _ _ ↦ Iff.rfl
    obtain ⟨i, hiH, a, haP, hai, hc⟩ := (h r u hr hru hrq).2 _ hD'
      ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun x hx n hn ↦ by
        obtain ⟨i, hi, hie, a, ha, hax, hai⟩ := hDt x hx n hn
        exact ⟨i, hi, hie, a, ha, hax, ZFSet.mem_inter.mpr
          ⟨hai, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩⟩
    exact ⟨a, ZFSet.mem_sep.mpr ⟨haP, i, hiH, (ZFSet.mem_inter.mp hai).1⟩, hc⟩

/-- **The forcing with big families keeps escapes.** -/
theorem fmPoset_keepsEscape : KeepsEscape V (fmPoset V) := fun _ _ hc ↦
  fmPoset_rows hc

assert_standard_axioms fmPoset_keepsEscape

end TopologyByExample.Forcing.FilterMiller
