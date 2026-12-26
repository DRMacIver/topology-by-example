/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Decide

/-!
# Laver forcing relative to a family of coideals

A selective coideal is attached to every finite sequence of natural numbers. A condition consists
of a stem, which is a finite sequence, and a set of pairs `(t, k)` which for every finite sequence
`t` gives the set of the permitted next terms, a member of the coideal at `t`. A stronger condition
has a longer stem, whose new terms were permitted, and permits fewer terms at the sequences
extending the stem. The coideals at different sequences are not related to each other. If all of
them consist of the infinite sets, this is Laver forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias CreatureTower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {C F G R X Y s t u v x y k l p q : ZFSet.{u}}

/-! ### Sections and finite sequences -/

/-- The section of a set of pairs. -/
def sec (R x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ R) (ran R)

/-- The members of a section. -/
theorem mem_sec : y ∈ sec R x ↔ ZFSet.pair x y ∈ R :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ mem_ran.mpr ⟨x, h⟩)

/-- Sections belong to the model. -/
theorem sec_mem (hR : R ∈ N) (hx : x ∈ N) : sec R x ∈ N :=
  sep_mem_of_definable (by zfdef) (ran_mem hR)

/-- The section is a definable function. -/
theorem definable_sec : Definable3 N (fun y R x ↦ y = sec R x) := by
  have h : Definable3 N (fun y R x ↦ (∀ k ∈ y, ZFSet.pair x k ∈ R) ∧
      ∀ k ∈ ran R, ZFSet.pair x k ∈ R → k ∈ y) :=
    ((PureDelta0.ball 0 (PureDelta0.pair_mem 3 0 2)).and (PureDelta0.ball_ran 1
      ((PureDelta0.pair_mem 3 0 2).imp (PureDelta0.mem 0 1)))).toDefinablePred
  exact h.of_iff fun ρ _ ↦ ⟨fun h ↦ ZFSet.ext fun k ↦ ⟨fun hk ↦ mem_sec.mpr (h.1 k hk),
    fun hk ↦ h.2 k (mem_ran.mpr ⟨_, mem_sec.mp hk⟩) (mem_sec.mp hk)⟩, fun (h : ρ 0 = _) ↦ h ▸
      ⟨fun _ hk ↦ mem_sec.mp hk, fun _ _ h ↦ mem_sec.mpr h⟩⟩

/-- Sections of definable terms are definable terms. -/
theorem dt_sec {a b : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm N a) (hb : DefTerm N b) :
    DefTerm N (fun ρ ↦ sec (a ρ) (b ρ)) :=
  .app2 definable_sec (fun _ h _ h' ↦ sec_mem h h') ha hb

/-- Finite sequences of natural numbers belong to the model. -/
theorem seq_mem (hs : s ∈ finSeqs ZFSet.omega) : s ∈ N := trans (finSeqs_mem_of_mem omega_mem) hs

/-- The entries of a pair in the model belong to the model. -/
theorem pair_parts (h : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N := by
  have h' : ({x, y} : ZFSet.{u}) ∈ N := trans h (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨trans h' (ZFSet.mem_pair.mpr (.inl rfl)), trans h' (ZFSet.mem_pair.mpr (.inr rfl))⟩

omit [TransitiveModel N] in
/-- Inclusion of finite sequences is antisymmetric. -/
theorem sub_antisymm (h : s ⊆ t) (h' : t ⊆ s) : s = t :=
  ZFSet.ext fun _ ↦ ⟨fun hx ↦ h hx, fun hx ↦ h' hx⟩

/-- An initial segment of a sequence which is itself a one-term extension. -/
theorem snoc_subset_snoc (ht : t ∈ finSeqs ZFSet.omega) (hu : u ∈ finSeqs ZFSet.omega)
    (hk : k ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega) (h : snoc u l ⊆ snoc t k) :
    (u = t ∧ l = k) ∨ snoc u l ⊆ t := by
  refine ((subset_snoc_iff (snoc_mem_finSeqs hu hl) ht hk).mp h).imp_left fun h ↦ ?_
  obtain rfl := snoc_stem_inj hu ht hl hk h
  exact ⟨rfl, snoc_inj hu hl hk h⟩

/-- A one-term extension is not contained in the sequence. -/
theorem not_snoc_subset : ¬ snoc t k ⊆ t := fun h ↦
  snoc_ne t k (sub_antisymm h (subset_snoc t k))

/-- A proper initial segment is followed by a term. -/
theorem exists_next (hs : s ∈ finSeqs ZFSet.omega) (ht : t ∈ finSeqs ZFSet.omega) (hst : s ⊆ t)
    (hne : s ≠ t) : ∃ k ∈ ZFSet.omega, snoc s k ⊆ t := by
  obtain ⟨hd, h⟩ := exists_snoc_subset_of_ssubset hs ht hst hne
  exact ⟨_, finSeqs_apply_mem_omega ht hd, h⟩

/-- Two extensions by one term which lie below the same sequence are equal. -/
theorem snoc_unique (hu : u ∈ finSeqs ZFSet.omega) (h : snoc t k ⊆ u) (h' : snoc t l ⊆ u) :
    k = l :=
  (finSeqs_isFunction hu).2 _ _ _ (h (mem_snoc.mpr (.inl rfl))) (h' (mem_snoc.mpr (.inl rfl)))

/-- Induction on the finite sequences extending a given one. -/
theorem seq_induction (hs : s ∈ finSeqs ZFSet.omega) {P : ZFSet.{u} → Prop} (h0 : P s)
    (h1 : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ k ∈ ZFSet.omega, P t → P (snoc t k))
    (ht : t ∈ finSeqs ZFSet.omega) (hst : s ⊆ t) : P t := by
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
  induction n generalizing t with
  | zero =>
    have hd := finSeqs_subset_dom_of_subset hst
    rw [hn] at hd
    have : dom s = dom t := by
      rw [hn]
      exact (ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (hd hx)
    exact finSeqs_eq_of_subset_dom_eq hs ht hst this ▸ h0
  | succ n ih =>
    by_cases he : s = t
    · exact he ▸ h0
    have hm : zfNat n ∈ dom t := hn ▸ zfNat_mem_iff.mpr n.lt_succ_self
    have hr := restrict_succ_eq_snoc ht hm
    have hr' : restrict t (insert (zfNat n) (zfNat n)) = t :=
      (congrArg (restrict t) hn.symm).trans (finSeqs_restrict_self ht)
    rw [hr'] at hr
    have hsub := (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)).isTransitive _ hm
    have hrs := restrict_mem_finSeqs ht hsub (zfNat_mem_omega n)
    have hk := finSeqs_apply_mem_omega ht hm
    have hsr : s ⊆ restrict t (zfNat n) :=
      ((subset_snoc_iff hs hrs hk).mp (hr ▸ hst)).resolve_left fun h ↦ he (h.trans hr.symm)
    rw [hr]
    refine h1 _ hrs hsr _ hk (ih hrs hsr ?_)
    exact dom_restrict_of_subset hsub

/-! ### Conditions -/

/-- A selective coideal is attached to every finite sequence of natural numbers. -/
structure Family (N : Set ZFSet.{u}) (C : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : C ∈ N
  /-- Its sections are selective coideals. -/
  coideal : ∀ t ∈ finSeqs ZFSet.omega, Coideal N (sec C t)

/-- A set of permitted terms: for each finite sequence a member of the coideal is given. -/
structure Body (N : Set ZFSet.{u}) (C F : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : F ∈ N
  /-- It is a set of pairs of a sequence and a number. -/
  sub : F ⊆ ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega
  /-- The terms permitted at a sequence form a member of the coideal. -/
  part : ∀ t ∈ finSeqs ZFSet.omega, sec F t ∈ sec C t

/-- The set `G` permits fewer terms than `F` at the sequences extending `t`. -/
def Thin (t G F : ZFSet.{u}) : Prop := ∀ u ∈ finSeqs ZFSet.omega, t ⊆ u → sec G u ⊆ sec F u

/-- The sequence `t` extends `s` by terms permitted by `F`. -/
def Reach (s F t : ZFSet.{u}) : Prop :=
  s ⊆ t ∧ ∀ u ∈ finSeqs ZFSet.omega, ∀ k ∈ ZFSet.omega, s ⊆ u → snoc u k ⊆ t → k ∈ sec F u

/-- The relation `Thin` is definable. -/
theorem definable_thin : Definable3 N Thin := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  unfold Thin
  zfdef [dt_sec (N := N) (.var 1) (.var 0), dt_sec (N := N) (.var 2) (.var 0),
    dt_sec (N := N) (.var 3) (.var 0)]

/-- The relation `Reach` is definable. -/
theorem definable_reach : Definable3 N Reach := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  unfold Reach
  zfdef [dt_sec (N := N) (.var 3) (.var 1), dt_snoc (N := N) (.var 1) (.var 0)]

omit [TransitiveModel N] in
/-- The relation `Thin` is reflexive. -/
theorem Thin.refl : Thin t F F := fun _ _ _ _ h ↦ h

omit [TransitiveModel N] in
/-- The relation `Thin` is transitive. -/
theorem Thin.trans (h : Thin t X G) (h' : Thin t G F) : Thin t X F :=
  fun u hu htu _ hk ↦ h' u hu htu (h u hu htu hk)

omit [TransitiveModel N] in
/-- The relation `Thin` passes to longer sequences. -/
theorem Thin.mono (h : Thin s G F) (hst : s ⊆ t) : Thin t G F :=
  fun u hu htu ↦ h u hu fun _ hx ↦ htu (hst hx)

omit [TransitiveModel N] in
/-- The stem is reached. -/
theorem Reach.refl : Reach s F s :=
  ⟨fun _ h ↦ h, fun _ _ _ _ h h' ↦ (not_snoc_subset fun _ hx ↦ h (h' hx)).elim⟩

/-- A permitted term may be added. -/
theorem Reach.step (h : Reach s F t) (ht : t ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hkF : k ∈ sec F t) : Reach s F (snoc t k) :=
  ⟨fun _ hx ↦ subset_snoc _ _ (h.1 hx), fun u hu l hl hsu hul ↦
    (snoc_subset_snoc ht hu hk hl hul).elim (fun h ↦ h.1 ▸ h.2 ▸ hkF) fun h' ↦ h.2 u hu l hl hsu h'⟩

omit [TransitiveModel N] in
/-- Reaching is preserved if more terms are permitted. -/
theorem Reach.mono (h : Reach s G t) (hGF : Thin s G F) : Reach s F t :=
  ⟨h.1, fun u hu k hk hsu hut ↦ hGF u hu hsu (h.2 u hu k hk hsu hut)⟩

/-- Reaching is transitive. -/
theorem Reach.trans (h : Reach s F t) (h' : Reach t F u) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) : Reach s F u := by
  refine ⟨fun _ hx ↦ h'.1 (h.1 hx), fun w hw k hk hsw hwu ↦ ?_⟩
  have hws := snoc_mem_finSeqs hw hk
  rcases finSeqs_prefix_linear ht hws hu h'.1 hwu with h1 | h1
  · rcases (subset_snoc_iff ht hw hk).mp h1 with rfl | h1
    · exact h.2 w hw k hk hsw fun _ h ↦ h
    · exact h'.2 w hw k hk h1 hwu
  · exact h.2 w hw k hk hsw h1

omit [TransitiveModel N] in
/-- A sequence which is reached is also reached from the sequences in between. -/
theorem Reach.of_le (h : Reach s F u) (hst : s ⊆ t) (htu : t ⊆ u) : Reach t F u :=
  ⟨htu, fun w hw k hk htw hwu ↦ h.2 w hw k hk (fun _ hx ↦ htw (hst hx)) hwu⟩

omit [TransitiveModel N] in
/-- The initial segments of a sequence which is reached are reached. -/
theorem Reach.initial (h : Reach s F u) (hst : s ⊆ t) (htu : t ⊆ u) : Reach s F t :=
  ⟨hst, fun w hw k hk hsw hwt ↦ h.2 w hw k hk hsw fun _ hx ↦ htu (hwt hx)⟩

/-- A sequence which is reached is the stem, or a permitted first term leads to it. -/
theorem Reach.eq_or_first (h : Reach s F t) (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) :
    s = t ∨ ∃ k ∈ ZFSet.omega, k ∈ sec F s ∧ snoc s k ⊆ t := by
  refine or_iff_not_imp_left.mpr fun hne ↦ ?_
  obtain ⟨k, hk, hkt⟩ := exists_next hs ht h.1 hne
  exact ⟨k, hk, h.2 s hs k hk (fun _ h ↦ h) hkt, hkt⟩

/-- Induction on the sequences which are reached. -/
theorem Reach.rec_on {P : ZFSet.{u} → Prop} (h : Reach s F t) (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) (h0 : P s)
    (h1 : ∀ t ∈ finSeqs ZFSet.omega, Reach s F t → ∀ k ∈ ZFSet.omega, k ∈ sec F t →
      P t → P (snoc t k)) : P t := by
  refine seq_induction hs (P := fun t ↦ Reach s F t → P t) (fun _ ↦ h0)
    (fun t ht hst k hk ih h ↦ ?_) ht h.1 h
  have h' := h.initial hst (subset_snoc t k)
  exact h1 t ht h' k hk (h.2 t ht k hk hst fun _ h ↦ h) (ih h')

/-- The set of the sets of permitted terms. -/
noncomputable def bodies (N : Set ZFSet.{u}) [TransitiveModel N] (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun F ↦ ∀ t ∈ finSeqs ZFSet.omega, sec F t ∈ sec C t)
    (powersetIn N (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega))

/-- The members of `bodies`. -/
theorem mem_bodies : F ∈ bodies N C ↔ Body N C F := by
  refine ZFSet.mem_sep.trans ?_
  rw [mem_powersetIn (prod_mem (finSeqs_mem_of_mem omega_mem) omega_mem)]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ ↦ ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨⟨h1, h2⟩, h3⟩⟩

/-- The set of the sets of permitted terms belongs to the model. -/
theorem bodies_mem (hC : C ∈ N) : bodies N C ∈ N := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have h : Definable1 N (fun F ↦ ∀ t ∈ finSeqs ZFSet.omega, sec F t ∈ sec C t) := by
    zfdef [dt_sec (N := N) (.var 1) (.var 0), dt_sec (N := N) (.const hC) (.var 0)]
  exact sep_mem_of_definable h (powersetIn_mem (prod_mem hF omega_mem))

/-- The order: the new stem is reached, and fewer terms are permitted above it. -/
def Stronger (q p : ZFSet.{u}) : Prop :=
  ∃ t G s F, q = ZFSet.pair t G ∧ p = ZFSet.pair s F ∧ Reach s F t ∧ Thin t G F

omit [TransitiveModel N] in
/-- The order on pairs. -/
theorem stronger_iff : Stronger (ZFSet.pair t G) (ZFSet.pair s F) ↔ Reach s F t ∧ Thin t G F := by
  refine ⟨?_, fun h ↦ ⟨t, G, s, F, rfl, rfl, h⟩⟩
  rintro ⟨t, G, s, F, h1, h2, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  exact h

/-- The order is definable. -/
theorem definable_stronger : Definable2 N Stronger := by
  have h1 := definable_thin (N := N)
  have h2 := definable_reach (N := N)
  have h : Definable2 N (fun q p ↦ ∃ t ∈ N, ∃ G ∈ N, ∃ s ∈ N, ∃ F ∈ N,
      q = ZFSet.pair t G ∧ p = ZFSet.pair s F ∧ Reach s F t ∧ Thin t G F) := by zfdef [h1, h2]
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨t, _, G, _, s, _, F, _, h⟩ ↦ ⟨t, G, s, F, h⟩,
    fun ⟨t, G, s, F, hq, hp, h⟩ ↦ ?_⟩
  obtain ⟨ht, hG⟩ := pair_parts (hq ▸ hρ 0)
  obtain ⟨hs, hF⟩ := pair_parts (hp ▸ hρ 1)
  exact ⟨t, ht, G, hG, s, hs, F, hF, hq, hp, h⟩

variable (hC : Family N C)

/-- All terms are permitted. -/
theorem body_top (hC : Family N C) :
    Body N C (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega) := by
  refine ⟨prod_mem (finSeqs_mem_of_mem omega_mem) omega_mem, fun _ h ↦ h, fun t ht ↦ ?_⟩
  have : sec (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega) t = ZFSet.omega :=
    ZFSet.ext fun k ↦ mem_sec.trans (ZFSet.pair_mem_prod.trans (and_iff_right ht))
  rw [this]
  exact (hC.coideal t ht).top

/-- Laver forcing relative to a family of selective coideals. -/
noncomputable def poset (hC : Family N C) : ForcingPoset N where
  P := ZFSet.prod (finSeqs ZFSet.omega) (bodies N C)
  le := ZFSet.pairSep Stronger (ZFSet.prod (finSeqs ZFSet.omega) (bodies N C))
    (ZFSet.prod (finSeqs ZFSet.omega) (bodies N C))
  one := ZFSet.pair ∅ (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega)
  P_mem := prod_mem (finSeqs_mem_of_mem omega_mem) (bodies_mem hC.mem)
  le_mem := pairSep_mem definable_stronger
    (prod_mem (finSeqs_mem_of_mem omega_mem) (bodies_mem hC.mem))
    (prod_mem (finSeqs_mem_of_mem omega_mem) (bodies_mem hC.mem))
  one_mem := pair_mem (empty_mem _) (body_top hC).mem
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, mem_bodies.mpr (body_top hC)⟩
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ by
    obtain ⟨s, -, F, -, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, hp, rfl, stronger_iff.mpr ⟨.refl, .refl⟩⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨_, hp, _, hq, he, h1⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, hr, he, h2⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨u, hu, X, -, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨t, ht, G, -, rfl⟩ := ZFSet.mem_prod.mp hq
    obtain ⟨s, -, F, -, rfl⟩ := ZFSet.mem_prod.mp hr
    obtain ⟨h1, h1'⟩ := stronger_iff.mp h1
    obtain ⟨h2, h2'⟩ := stronger_iff.mp h2
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, hr, rfl, stronger_iff.mpr
      ⟨h2.trans (h1.mono h2') ht hu, h1'.trans (h2'.mono h1.1)⟩⟩
  le_one := fun p hp ↦ by
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    have h1 {u k : ZFSet.{u}} (hu : u ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega) :
        k ∈ sec (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega) u :=
      mem_sec.mpr (ZFSet.pair_mem_prod.mpr ⟨hu, hk⟩)
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, ZFSet.pair_mem_prod.mpr
      ⟨empty_mem_finSeqs_omega, mem_bodies.mpr (body_top hC)⟩, rfl, stronger_iff.mpr
        ⟨⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun u hu k hk _ _ ↦ h1 hu hk⟩,
          fun u hu _ k hk ↦ h1 hu (ZFSet.pair_mem_prod.mp
            ((mem_bodies.mp hF).sub (mem_sec.mp hk))).2⟩⟩

/-- The conditions are the pairs of a finite sequence and a set of permitted terms. -/
theorem mem_poset : p ∈ (poset hC).P ↔
    ∃ s ∈ finSeqs ZFSet.omega, ∃ F, Body N C F ∧ p = ZFSet.pair s F := by
  refine ZFSet.mem_prod.trans ⟨fun ⟨s, hs, F, hF, h⟩ ↦ ⟨s, hs, F, mem_bodies.mp hF, h⟩,
    fun ⟨s, hs, F, hF, h⟩ ↦ ⟨s, hs, F, mem_bodies.mpr hF, h⟩⟩

/-- A finite sequence and a set of permitted terms form a condition. -/
theorem Body.mem_P (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) :
    ZFSet.pair s F ∈ (poset hC).P := (mem_poset hC).mpr ⟨s, hs, F, hF, rfl⟩

/-- The order between two conditions. -/
theorem Body.le (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) (hG : Body N C G)
    (ht : t ∈ finSeqs ZFSet.omega) (h : Reach s F t) (h' : Thin t G F) :
    (poset hC).Le (ZFSet.pair t G) (ZFSet.pair s F) :=
  ZFSet.mem_pairSep.mpr ⟨_, hG.mem_P hC ht, _, hF.mem_P hC hs, rfl, stronger_iff.mpr ⟨h, h'⟩⟩

/-- Permitting fewer terms gives a stronger condition. -/
theorem Body.thin_le (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) (hG : Body N C G)
    (h : Thin s G F) : (poset hC).Le (ZFSet.pair s G) (ZFSet.pair s F) :=
  hF.le hC hs hG hs .refl h

/-- The conditions below a given condition. -/
theorem of_le (h : (poset hC).Le q (ZFSet.pair s F)) : ∃ t ∈ finSeqs ZFSet.omega, ∃ G,
    Body N C G ∧ q = ZFSet.pair t G ∧ Reach s F t ∧ Thin t G F := by
  obtain ⟨_, hq, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨t, ht, G, hG, rfl⟩ := (mem_poset hC).mp hq
  exact ⟨t, ht, G, hG, rfl, stronger_iff.mp h⟩

omit [TransitiveModel N] in
/-- Permitted terms are natural numbers. -/
theorem Body.omega (hF : Body N C F) (hk : k ∈ sec F t) : k ∈ ZFSet.omega :=
  (ZFSet.pair_mem_prod.mp (hF.sub (mem_sec.mp hk))).2

omit [TransitiveModel N] in
include hC in
/-- Some term is permitted beyond any bound. -/
theorem Body.exists_large (hF : Body N C F) (ht : t ∈ finSeqs ZFSet.omega) (hl : l ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, k ∈ sec F t ∧ l ∈ k := by
  obtain ⟨k, hk, h⟩ := ((hC.coideal t ht).inf _ (hF.part t ht)).2 l hl
  exact ⟨k, hF.omega hk, hk, h⟩

omit [TransitiveModel N] in
include hC in
/-- Arbitrarily long sequences are reached. -/
theorem Body.exists_long (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) (n : ℕ) :
    ∃ t ∈ finSeqs ZFSet.omega, Reach s F t ∧ zfNat n ∈ dom t := by
  induction n with
  | zero =>
    obtain ⟨k, hk, hkF, -⟩ := hF.exists_large hC hs ZFSet.omega_zero
    refine ⟨_, snoc_mem_finSeqs hs hk, .step .refl hs hk hkF, ?_⟩
    rw [dom_snoc hs hk]
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
    rw [hm]
    exact zfNat_mem_iff.mpr m.succ_pos
  | succ n ih =>
    obtain ⟨t, ht, hst, hn⟩ := ih
    obtain ⟨k, hk, hkF, -⟩ := hF.exists_large hC ht ZFSet.omega_zero
    refine ⟨_, snoc_mem_finSeqs ht hk, hst.step ht hk hkF, ?_⟩
    rw [dom_snoc ht hk]
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    rw [hm] at hn ⊢
    exact zfNat_mem_iff.mpr (Nat.succ_lt_succ (zfNat_mem_iff.mp hn))

end TopologyByExample.Forcing.CoidealTree
