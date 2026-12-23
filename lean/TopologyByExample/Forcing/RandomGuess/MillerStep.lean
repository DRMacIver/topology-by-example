/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Basic
import TopologyByExample.Forcing.RandomGuess.MillerFan
import TopologyByExample.Forcing.RandomGuess.MillerGame
import TopologyByExample.Forcing.RandomGuess.Names
public import TopologyByExample.Forcing.RandomGuess.Merge
public import TopologyByExample.Forcing.Miller.Poset
import TopologyByExample.Forcing.RandomGuess.Limit

/-!
# Miller forcing has the one-step property

Let `N` be a good countable elementary submodel for which Fatou's lemma holds. We construct a Miller
tree by a branching process whose states consist of a node, a condition in `N`, a table of names in
`N` with an interpretation, and demands on finitely many rows of the table which are satisfied by
the interpretation. In each step the condition is strengthened to fulfil a task, which adds a row to
the table, and then replaced by conditions above infinitely many immediate successors of a node.
In a generic extension given by the resulting tree the states along the generic branch show that
the demands are satisfied and that the extension of `N` is good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

section States

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : TestSystem.{u}}
  {θ N v C W D Z g x y e k : ZFSet.{u}} {c c' : ℕ}

/-- The data of a state. -/
private noncomputable def dat (c W D Z g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair c (ZFSet.pair W (ZFSet.pair D (ZFSet.pair Z g)))

private theorem dat_inj {c W D Z g c' W' D' Z' g' : ZFSet.{u}} :
    dat c W D Z g = dat c' W' D' Z' g' ↔ c = c' ∧ W = W' ∧ D = D' ∧ Z = Z' ∧ g = g' := by
  simp only [dat, ZFSet.pair_inj]

private theorem state_inj {v C z v' C' z' : ZFSet.{u}} (h : state v C z = state v' C' z') :
    v = v' ∧ C = C' ∧ z = z' := by
  simpa only [state, ZFSet.pair_inj] using h

private structure IsState (V : Set ZFSet.{u}) [TransitiveModel V] (T : TestSystem.{u})
    (N v C : ZFSet.{u}) (c : ℕ) (W D Z g : ZFSet.{u}) : Prop where
  C_mem : C ∈ N
  W_mem : W ∈ N
  D_mem : D ∈ N
  Z_mem : Z ∈ N
  g_mem : g ∈ N
  cond : C ∈ (millerPoset V).P
  node : v ∈ C
  comp : ∀ t ∈ C, t ⊆ v ∨ v ⊆ t
  rated : Rated {T.W} W
  table : Table (millerPoset V) grid T.A W D
  values : Values T.A W g
  demand : Demand (zfNat c) Z
  reads : ReadsF T.A (millerPoset V) g D C
  free : FreeF T.bad g Z

private def StateR (V : Set ZFSet.{u}) [TransitiveModel V] (T : TestSystem.{u})
    (N x : ZFSet.{u}) : Prop :=
  ∃ v ∈ finSeqs ZFSet.omega, ∃ C ∈ N, ∃ c ∈ ZFSet.omega, ∃ W ∈ N, ∃ D ∈ N, ∃ Z ∈ N, ∃ g ∈ N,
    x = state v C (dat c W D Z g) ∧ C ∈ (millerPoset V).P ∧ v ∈ C ∧
    (∀ t ∈ C, (∀ y ∈ t, y ∈ v) ∨ ∀ y ∈ v, y ∈ t) ∧
    (∀ e ∈ ZFSet.omega, ∀ m ∈ V, ∀ a ∈ V, ZFSet.pair (ZFSet.pair e m) a ∈ W →
      ZFSet.pair m a ∈ T.W) ∧
    TableR (millerPoset V).P (millerPoset V).le grid T.A W D ∧
    g ⊆ ZFSet.prod grid T.A ∧ ValB T.A W g ∧
    ((∀ z ∈ Z, ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, z = ZFSet.pair e m ∧ e ∈ c) ∧
      ∀ e ∈ c, ∃ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, (ZFSet.pair e m ∈ Z ↔ m ∉ k)) ∧
    ReadsF T.A (millerPoset V) g D C ∧ ∀ z ∈ Z, ∀ a ∈ V, ZFSet.pair z a ∈ g → a ∉ T.bad

/-- The set of data. -/
private noncomputable def dats (N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (ZFSet.prod N (ZFSet.prod N (ZFSet.prod N N)))

/-- The set of states. -/
private noncomputable def stateSet (V : Set ZFSet.{u}) [TransitiveModel V] (T : TestSystem.{u})
    (N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (StateR V T N) (ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.prod (millerP V) (dats N)))

private theorem pairs_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V := by
  have h1 : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by simp [ZFSet.pair]
  have h2 := trans h h1
  exact ⟨trans h2 (by simp), trans h2 (by simp)⟩

private theorem stateSet_mem (hI : T.IsIn V) (hN : N ∈ V) : stateSet V T N ∈ V := by
  obtain ⟨hA, hW, hbad, -⟩ := hI
  have hω := omega_mem (M := V)
  have hF := finSeqs_mem_of_mem hω
  have hP := (millerPoset V).P_mem
  have hl := (millerPoset V).le_mem
  have hgr : grid ∈ V := prod_mem hω hω
  have hGA := prod_mem hgr hA
  have hd : dats N ∈ V := prod_mem hω (prod_mem hN (prod_mem hN (prod_mem hN hN)))
  refine sep_mem_of_definable ?_ (prod_mem hF (prod_mem hP hd))
  unfold StateR TableR ValB ReadsF dat state
  simp only [ZFSet.subset_def]
  zfdef

private theorem mem_stateSet (hN : N ∈ V) {z : ZFSet.{u}} : state v C z ∈ stateSet V T N ↔
    ∃ (c : ℕ) (W D Z g : ZFSet.{u}), z = dat (zfNat c) W D Z g ∧ IsState V T N v C c W D Z g := by
  constructor
  · intro h
    obtain ⟨-, v', -, C', h1, c, hc, W, h2, D, h3, Z, h4, g, h5, he, h6, h7, h8, h9, h10, h11, h12,
      h13, h14, h15⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl, rfl⟩ := state_inj he
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    refine ⟨c, W, D, Z, g, rfl, h1, h2, h3, h4, h5, h6, h7, h8, fun e he ↦
      ⟨_, ZFSet.mem_singleton.mpr rfl, fun m a h ↦ ?_⟩, tableR_iff.mp h10, (valB_iff h11).mp h12,
      demand_iff.mpr h13, h14, fun z hz a ha ↦ h15 z hz a (pairs_mem (trans (trans hN h5) ha)).2 ha⟩
    obtain ⟨a1, a2⟩ := pairs_mem (trans (trans hN h2) h)
    exact h9 e he m (pairs_mem a1).2 a a2 h
  · rintro ⟨c, W, D, Z, g, rfl, h⟩
    have hv := (mem_millerP.mp h.cond).2.1 h.node
    have hc := zfNat_mem_omega.{u} c
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, ZFSet.pair_mem_prod.mpr ⟨h.cond,
      ZFSet.pair_mem_prod.mpr ⟨hc, ZFSet.pair_mem_prod.mpr ⟨h.W_mem, ZFSet.pair_mem_prod.mpr
        ⟨h.D_mem, ZFSet.pair_mem_prod.mpr ⟨h.Z_mem, h.g_mem⟩⟩⟩⟩⟩⟩, v, hv, C, h.C_mem, _, hc, W,
      h.W_mem, D, h.D_mem, Z, h.Z_mem, g, h.g_mem, rfl, h.cond, h.node, h.comp,
      fun e he m _ a _ hm ↦ ?_, tableR_iff.mpr h.table, h.values.func.1,
      (valB_iff h.values.func.1).mpr h.values, demand_iff.mp h.demand, h.reads,
      fun z hz a _ ha ↦ h.free z hz a ha⟩
    obtain ⟨ρ, hρ, h1⟩ := h.rated e he
    exact ZFSet.mem_singleton.mp hρ ▸ h1 m a hm

/-- The state `y` refines the state `x` and fulfils the task with number `i` in the enumeration
`e`. -/
private def Next (V : Set ZFSet.{u}) [TransitiveModel V] (T : TestSystem.{u})
    (N e i x y : ZFSet.{u}) : Prop :=
  ∃ v ∈ V, ∃ C ∈ V, ∃ c ∈ V, ∃ W ∈ V, ∃ D ∈ V, ∃ Z ∈ V, ∃ g ∈ V, x = state v C (dat c W D Z g) ∧
  ∃ v' ∈ V, ∃ C' ∈ V, ∃ W' ∈ V, ∃ D' ∈ V, ∃ Z' ∈ V, ∃ g' ∈ V,
    y = state v' C' (dat (insert c c) W' D' Z' g') ∧
    (∀ z ∈ Z, z ∈ Z') ∧
    (∀ r ∈ V, ∀ e ∈ c, ∀ m ∈ V, ∀ a ∈ V,
      (ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D ↔
        ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D')) ∧
    (∀ e ∈ i, ∀ m ∈ i, ZFSet.pair e m ∈ Z →
      ∃ a ∈ V, a ∉ T.bad ∧ ZFSet.pair C' (ZFSet.pair (ZFSet.pair e m) a) ∈ D') ∧
    ∃ t ∈ N, (∃ j ∈ ZFSet.omega, ZFSet.pair i (ZFSet.pair t j) ∈ e) ∧
      ((∀ r ∈ (millerPoset V).P, ∃ d ∈ t, ZFSet.pair d r ∈ (millerPoset V).le) →
        ∃ d ∈ t, ZFSet.pair C' d ∈ (millerPoset V).le) ∧
      (TableR (millerPoset V).P (millerPoset V).le ZFSet.omega T.B T.U t → ∃ n ∈ ZFSet.omega,
        n ∉ i ∧ ∃ b ∈ T.hit, ZFSet.pair C' (ZFSet.pair n b) ∈ t) ∧
      (TableR (millerPoset V).P (millerPoset V).le ZFSet.omega T.A T.W t → ∀ r ∈ V,
        ∀ m ∈ V, ∀ a ∈ V, (ZFSet.pair r (ZFSet.pair (ZFSet.pair c m) a) ∈ D' ↔
            ZFSet.pair r (ZFSet.pair m a) ∈ t))

private theorem definable_next (hI : T.IsIn V) (hN : N ∈ V) (he : e ∈ V) :
    Definable3 V (Next V T N e) := by
  obtain ⟨hA, hW, hbad, hB, hU, hhit, -⟩ := hI
  have hω := omega_mem (M := V)
  have hP := (millerPoset V).P_mem
  have hl := (millerPoset V).le_mem
  unfold Next TableR dat state
  zfdef

private theorem next_iff {v' C' W' D' Z' g' : ZFSet.{u}} {i : ℕ} (hN : N ∈ V)
    (h : IsState V T N v C c W D Z g) (h' : IsState V T N v' C' c' W' D' Z' g') :
    Next V T N e (zfNat i) (state v C (dat (zfNat c) W D Z g))
      (state v' C' (dat (zfNat c') W' D' Z' g')) ↔
      zfNat.{u} c' = insert (zfNat c) (zfNat c) ∧ Z ⊆ Z' ∧ SameRows (zfNat c) D D' ∧
      Safe T.bad D' Z (zfNat i) C' ∧
      ∃ t ∈ N, (∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat i) (ZFSet.pair t j) ∈ e) ∧
        Done T {T.W} (millerPoset V) t (zfNat i) (zfNat c) D' C' := by
  have hs {r y a D₁ : ZFSet.{u}} (hD : D₁ ∈ N) (hr : ZFSet.pair r (ZFSet.pair y a) ∈ D₁) :
      r ∈ V ∧ y ∈ V ∧ a ∈ V := by
    obtain ⟨h1, h2⟩ := pairs_mem (trans (trans hN hD) hr)
    exact ⟨h1, pairs_mem h2⟩
  constructor
  · rintro ⟨v₁, -, C₁, -, c₁, -, W₁, -, D₁, -, Z₁, -, g₁, -, he, v₂, -, C₂, -, W₂, -, D₂, -, Z₂, -,
      g₂, -, he', h1, h2, h3, t, ht, h4, h5, h6, h7⟩
    obtain ⟨-, rfl, e1⟩ := state_inj he
    obtain ⟨rfl, rfl, rfl, rfl, -⟩ := dat_inj.mp e1
    obtain ⟨-, rfl, e2⟩ := state_inj he'
    obtain ⟨hc, rfl, rfl, rfl, -⟩ := dat_inj.mp e2
    refine ⟨hc, fun z hz ↦ h1 z hz, fun r e he m a ↦ ?_, fun e he m hm hz ↦ ?_, t, ht, h4, h5,
      fun h ↦ h6 (tableR_iff.mpr h), fun ⟨ρ, hρ, h⟩ r m a ↦ ?_⟩
    · constructor
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h.D_mem hr
        exact (h2 r a1 e he m (pairs_mem a2).2 a a3).mp hr
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h'.D_mem hr
        exact (h2 r a1 e he m (pairs_mem a2).2 a a3).mpr hr
    · obtain ⟨a, -, h⟩ := h3 e he m hm hz
      exact ⟨a, h⟩
    · obtain rfl := ZFSet.mem_singleton.mp hρ
      have h8 := h7 (tableR_iff.mpr h)
      constructor
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h'.D_mem hr
        exact (h8 r a1 m (pairs_mem a2).2 a a3).mp hr
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs ht hr
        exact (h8 r a1 m a2 a a3).mpr hr
  · rintro ⟨hc, h1, h2, h3, t, ht, h4, h5⟩
    have hv {v C : ZFSet.{u}} (hC : C ∈ N) (hv : v ∈ C) : v ∈ V := trans (trans hN hC) hv
    have hcV := trans omega_mem (zfNat_mem_omega.{u} c) (M := V)
    refine ⟨_, hv h.C_mem h.node, _, trans hN h.C_mem, _, hcV, _, trans hN h.W_mem, _,
      trans hN h.D_mem, _, trans hN h.Z_mem, _, trans hN h.g_mem, rfl, _, hv h'.C_mem h'.node, _,
      trans hN h'.C_mem, _, trans hN h'.W_mem, _, trans hN h'.D_mem, _, trans hN h'.Z_mem, _,
      trans hN h'.g_mem, by rw [hc], fun z hz ↦ h1 hz, fun r _ e he m _ a _ ↦ h2 r e he m a,
      fun e he m hm hz ↦ ?_, t, ht, h4, h5.dense, fun h ↦ h5.catch_ (tableR_iff.mp h),
      fun h r _ m _ a _ ↦ h5.row ⟨_, ZFSet.mem_singleton.mpr rfl, tableR_iff.mp h⟩ r m a⟩
    obtain ⟨a, h6, h7⟩ := h3 e he m hm hz
    exact ⟨a, (hs h'.D_mem h7).2.2, h6, h7⟩

/-- States have successors. -/
private theorem exists_next (hm : Model V θ N) (hQN : Has N (millerPoset V)) (hT : T.Mem N)
    (hG : T.Good N) (hF : FatouAt T N) (hB : powersetIn V (ZFSet.prod grid T.A) ∈ N)
    (hen : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) e) (i : ℕ)
    (h : IsState V T N v C c W D Z g) :
    ∃ u ∈ finSeqs ZFSet.omega, v ⊆ u ∧ ∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, n ∈ j ∧ ∃ C' z',
      state (snoc u j) C' z' ∈ stateSet V T N ∧ C' ⊆ C ∧
        Next V T N e (zfNat i) (state v C (dat (zfNat c) W D Z g)) (state (snoc u j) C' z') := by
  have hN := hm.elem.1
  obtain ⟨t, htN, l, hl, htl⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hen.1 (zfNat_mem_omega i))
  have hte : ZFSet.pair (zfNat i) (ZFSet.pair t l) ∈ e := htl ▸
    pair_apply_mem (isFunction_of_isFunc hen.1)
      ((dom_eq_of_isFunc hen.1).symm ▸ zfNat_mem_omega i)
  obtain ⟨p, hp, W', hW', D', hD', g', hg', Z', hZ', h1, h2, h3, h4, h5, h6, h7, h8, h9, h10,
    h11⟩ := exists_switch hm hQN hT hG h.rated h.W_mem h.table h.D_mem h.values h.g_mem h.Z_mem
      h.demand h.cond h.C_mem h.reads h.free htN i
  have hpC := (millerPoset_le_iff.mp h1).2.2
  obtain ⟨u, hu, hvu, hn⟩ := exists_successors hm hQN hT hF hB h2 hW' h3 hD' hg' h5 h1.mem_left
    hp h6 h7 (mem_of_comparable h.node h.comp h1) fun t ht ↦ h.comp t (hpC ht)
  refine ⟨u, hu, hvu, fun n hn' ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
  obtain ⟨j, hj, C', hC', f, hf, h12, h13, h14, h15, h16, h17⟩ := hn n
  have hst : IsState V T N (snoc u (zfNat j)) C' (c + 1) W' D' Z' f :=
    ⟨hC', hW', hD', hZ', hf, h12.mem_left, h13, h14, h2, h3, h15, h5, h16, h17⟩
  refine ⟨_, zfNat_mem_omega j, zfNat_mem_iff.mpr hj, C', _, (mem_stateSet hN).mpr
    ⟨_, _, _, _, _, rfl, hst⟩, fun _ hx ↦ hpC ((millerPoset_le_iff.mp h12).2.2 hx),
    (next_iff hN h hst).mpr ⟨rfl, h8, h9, fun e he m hm hz ↦ ?_, t, htN, ⟨l, hl, hte⟩, fun hd ↦ ?_,
      fun ht ↦ ?_, h11.row⟩⟩
  · obtain ⟨a, ha, h18⟩ := h10 e he m hm hz
    exact ⟨a, ha, h3.down h12 h18⟩
  · obtain ⟨d, hd, h18⟩ := h11.dense hd
    exact ⟨d, hd, h12.trans h18⟩
  · obtain ⟨n, hn, hni, b, hb, h18⟩ := h11.catch_ ht
    exact ⟨n, hn, hni, b, hb, ht.down h12 h18⟩

end States

section OneStep

variable {M : CTM.{u}} {T : TestSystem.{u}} {θ N D g r O J z : ZFSet.{u}} {c : ℕ} {n : ℕ → ℕ}

/-- Demands on finitely many rows belong to the submodel. -/
private theorem exists_demand {V : Set ZFSet.{u}} [TransitiveModel V] (hm : Model V θ N)
    (hω : ZFSet.omega ∈ N) (n : ℕ → ℕ) (c : ℕ) : ∃ Z ∈ N, Z ⊆ grid ∧ ∀ e m : ℕ,
      ZFSet.pair (zfNat e) (zfNat m) ∈ Z ↔ e < c ∧ n e ≤ m := by
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hs : ZFSet.omega.{u} ⊆ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 hne
  induction c with
  | zero => exact ⟨∅, hs (zfNat_mem_omega 0), ZFSet.empty_subset _, fun e m ↦
      ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ (Nat.not_lt_zero _ h.1).elim⟩⟩
  | succ c ih =>
    obtain ⟨Z, hZ, -, h⟩ := ih
    have h1 := hs (zfNat_mem_omega c)
    have h2 := hs (zfNat_mem_omega (n c))
    refine ⟨ZFSet.sep (fun z ↦ z ∈ Z ∨ ∃ m ∈ ZFSet.omega, m ∉ zfNat (n c) ∧
      z = ZFSet.pair (zfNat c) m) grid, sep_mem_model hm (prod_in hm hω hω) (by bdef hne),
        ZFSet.sep_subset, fun e m ↦ ?_⟩
    rw [ZFSet.mem_sep, h, and_iff_right (ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)]
    constructor
    · rintro (⟨h3, h4⟩ | ⟨m', -, h3, h4⟩)
      · exact ⟨by omega, h4⟩
      · obtain ⟨h5, rfl⟩ := ZFSet.pair_inj.mp h4
        obtain rfl := zfNat_injective h5
        exact ⟨by omega, zfNat_notMem.mp h3⟩
    · rintro ⟨h3, h4⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp h3 with h3 | rfl
      · exact .inl ⟨h3, h4⟩
      · exact .inr ⟨_, zfNat_mem_omega m, zfNat_notMem.mpr h4, rfl⟩

/-- A table with an interpretation of its first `c` rows can be changed in the other rows such that
the whole table is interpreted. -/
private theorem exists_start_table {Q : ForcingPoset M.carrier} (hm : Model M.carrier θ N)
    (hQN : Has N Q) (hT : T.Mem N) (hDN : D ∈ N) (hD : NameTable T Q D) (hgN : g ∈ N)
    (h : Interprets T Q D c r g) : ∃ D' ∈ N, Table Q grid T.A (wide T.A T.W) D' ∧
      SameRows (zfNat c) D D' ∧ Values T.A (wide T.A T.W) g ∧
      ReadsF T.A Q g D' (apply r (zfNat 0)) := by
  have hω := omega_in hm hQN
  have hgr := grid_in hm hQN
  have hA := hT.A
  have hP := hQN.carrier
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hs : ZFSet.omega.{u} ⊆ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 hne
  have hcN := hs (zfNat_mem_omega c)
  have hgf := h.double.func
  have hfn := isFunction_of_isFunc hgf
  have hgm (e m : ℕ) : ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
      (apply g (ZFSet.pair (zfNat e) (zfNat m))) ∈ g :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hgf).symm ▸ ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)
  have hga (e m : ℕ) : apply g (ZFSet.pair (zfNat e) (zfNat m)) ∈ T.A :=
    apply_mem_codomain hgf (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)
  let D' := ZFSet.sep (fun x ↦ ∃ p ∈ Q.P, ∃ y ∈ ZFSet.prod grid T.A, x = ZFSet.pair p y ∧
    ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ s ∈ grid, s = ZFSet.pair e m ∧ ∃ a ∈ T.A,
      y = ZFSet.pair s a ∧ ((e ∈ zfNat c ∧ x ∈ D) ∨ (e ∉ zfNat c ∧ y ∈ g)))
    (ZFSet.prod Q.P (ZFSet.prod grid T.A))
  have hgA := prod_in hm hgr hA
  have hD' : D' ∈ N := sep_mem_model hm (prod_in hm hP hgA) (by bdef hne)
  have hmem {p a : ZFSet.{u}} {e m : ℕ} : ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
      a) ∈ D' ↔ (e < c ∧ ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D) ∨
        (c ≤ e ∧ p ∈ Q.P ∧ ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a ∈ g) := by
    constructor
    · intro hx
      obtain ⟨-, p', hp, y, -, h1, e', -, m', -, s, -, rfl, a', -, h2, h3⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      rcases h3 with ⟨h3, h5⟩ | ⟨h3, h5⟩
      · exact .inl ⟨zfNat_mem_iff.mp h3, h5⟩
      · exact .inr ⟨zfNat_notMem.mp h3, hp, h5⟩
    · intro hx
      have h1 : p ∈ Q.P ∧ a ∈ T.A := by
        rcases hx with ⟨-, h1⟩ | ⟨-, h1, h2⟩
        · obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hD.sub h1)
          exact ⟨h1, (ZFSet.pair_mem_prod.mp h2).2⟩
        · exact ⟨h1, (ZFSet.pair_mem_prod.mp (hgf.1 h2)).2⟩
      have h2 : ZFSet.pair (zfNat.{u} e) (zfNat m) ∈ grid :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩
      have h3 := ZFSet.pair_mem_prod.mpr ⟨h2, h1.2⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1.1, h3⟩, p, h1.1, _, h3, rfl, _,
        zfNat_mem_omega e, _, zfNat_mem_omega m, _, h2, rfl, a, h1.2, rfl, ?_⟩
      exact hx.imp (fun h ↦ ⟨zfNat_mem_iff.mpr h.1, h.2⟩) fun h ↦ ⟨zfNat_notMem.mpr h.1, h.2.2⟩
  have hsm {e m : ℕ} {a : ZFSet.{u}} (ha : ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a ∈ g) :
      ZFSet.pair (zfNat m) a ∈ T.W := apply_eq_of_mem hfn ha ▸ h.double.small e m
  have hsub {p x a : ZFSet.{u}} (hx : ZFSet.pair p (ZFSet.pair x a) ∈ D') :
      ∃ e m : ℕ, x = ZFSet.pair (zfNat e) (zfNat m) ∧ a ∈ T.A := by
    obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp h1
    obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp h1
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨e, m, rfl, h2⟩
  refine ⟨D', hD', ⟨ZFSet.sep_subset, fun {p q x} hle hx ↦ ?_, fun {p x a b} h1 h2 ↦ ?_,
    fun {p x a} hx ↦ ?_, fun p hp x hx ↦ ?_⟩, fun p e he m a ↦ ?_, ⟨hgf, fun x hx ↦ ?_⟩,
    fun i hi ↦ ?_⟩
  · obtain ⟨x, -, a, -, rfl⟩ := ZFSet.mem_prod.mp
      (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).2
    obtain ⟨e, m, rfl, -⟩ := hsub hx
    exact hmem.mpr ((hmem.mp hx).imp (fun h ↦ ⟨h.1, hD.down hle h.2⟩)
      fun h ↦ ⟨h.1, hle.mem_left, h.2.2⟩)
  · obtain ⟨e, m, rfl, -⟩ := hsub h1
    rcases hmem.mp h1 with ⟨h3, h4⟩ | ⟨h3, -, h4⟩ <;> rcases hmem.mp h2 with ⟨h5, h6⟩ | ⟨h5, -, h6⟩
    · exact hD.unique h4 h6
    · omega
    · omega
    · exact hfn.2 _ _ _ h4 h6
  · obtain ⟨e, m, rfl, ha⟩ := hsub hx
    refine mem_wide.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m, ha, ?_⟩
    rcases hmem.mp hx with ⟨-, h4⟩ | ⟨-, -, h4⟩
    · exact hD.small h4
    · exact hsm h4
  · obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    rcases Nat.lt_or_ge e c with hec | hec
    · obtain ⟨q, a, h1, h2⟩ := hD.dense p hp e m
      exact ⟨q, a, h1, hmem.mpr (.inl ⟨hec, h2⟩)⟩
    · exact ⟨p, _, .refl hp, hmem.mpr (.inr ⟨hec, hp, hgm e m⟩)⟩
  · obtain ⟨e, hec, rfl⟩ := mem_zfNat.mp he
    constructor
    · intro hx
      obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (hD.sub hx)
      obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp h1).1
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp h1
      exact hmem.mpr (.inl ⟨hec, hx⟩)
    · intro hx
      obtain ⟨e', m', h1, -⟩ := hsub hx
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ((hmem.mp hx).resolve_right fun h ↦ h.1.not_gt hec).2
  · obtain ⟨y, hy, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hx)
    obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact mem_wide.mpr ⟨he, hm, ha, hsm hx⟩
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    refine ⟨apply r (zfNat i), (h.below i).mem_left, h.below i, fun e he m hm ↦ ?_⟩
    obtain ⟨e, -, rfl⟩ := mem_zfNat.mp he
    obtain ⟨m, hmi, rfl⟩ := mem_zfNat.mp hm
    refine ⟨_, hga e m, hgm e m, hmem.mpr ?_⟩
    rcases Nat.lt_or_ge e c with hec | hec
    · exact .inl ⟨hec, h.decides i e hec m hmi⟩
    · exact .inr ⟨hec, (h.below i).mem_left, hgm e m⟩

/-- The weakest condition of Miller forcing belongs to the submodel. -/
private theorem one_mem_of_has (hm : Model M.carrier θ N) (hQN : Has N (millerPoset M.carrier)) :
    (millerPoset M.carrier).one ∈ N := by
  have hP := hQN.carrier
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  obtain ⟨F, hF, h⟩ := hm.pick (sep_mem_model hm hP (R := fun F ↦ ∀ p ∈ (millerPoset M.carrier).P,
    ∀ t ∈ p, t ∈ F) (by bdef hne)) ⟨(millerPoset M.carrier).one, ZFSet.mem_sep.mpr
      ⟨(millerPoset M.carrier).one_mem_P, fun p hp t ht ↦ (mem_millerP.mp hp).2.1 ht⟩⟩
  obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp h
  suffices he : (millerPoset M.carrier).one = F from he ▸ hF
  exact ZFSet.ext fun t ↦ ⟨h2 _ (millerPoset M.carrier).one_mem_P t,
    fun h ↦ (mem_millerP.mp h1).2.1 h⟩

/-- The run of the process in a generic extension. -/
private theorem exists_run {q W Z e : ZFSet.{u}} {G : Set ZFSet.{u}} {s : ℕ → ZFSet.{u}}
    (hN : N ∈ M.carrier) (h0 : s 0 = state ∅ r (dat (zfNat c) W D Z g))
    (hs : ∀ k, s k ∈ stateSet M.carrier T N ∧ (∃ v C z, s k = state v C z ∧ C ∈ G) ∧
      Next M.carrier T N e (zfNat k) (s k) (s (k + 1))) (_ : q ∈ G) :
    ∃ C W' D' Z' t : ℕ → ZFSet.{u}, ∃ d : ℕ → ℕ,
      Thread T {T.W} (millerPoset M.carrier) G C W' D' Z' t d ∧ (∀ i, C i ∈ N) ∧ D' 0 = D ∧
        Z' 0 = Z ∧ ∀ i, ∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat i) (ZFSet.pair (t i) j) ∈ e := by
  choose h1 h2 h3 using hs
  choose v C x hx hC using h2
  have h4 (k : ℕ) := (mem_stateSet hN).mp (hx k ▸ h1 k)
  choose d W' D' Z' g' he hst using h4
  have hsk (k : ℕ) : s k = state (v k) (C k) (dat (zfNat (d k)) (W' k) (D' k) (Z' k) (g' k)) := by
    rw [hx k, he k]
  have h5 (k : ℕ) := (next_iff hN (hst k) (hst (k + 1))).mp (by
    have h := h3 k
    rwa [hsk k, hsk (k + 1)] at h)
  choose h6 h7 h8 h9 t ht h10 h11 using h5
  have h12 := (hsk 0).symm.trans h0
  obtain ⟨-, h12⟩ := ZFSet.pair_inj.mp h12
  obtain ⟨-, -, hD, hZ, -⟩ := dat_inj.mp (ZFSet.pair_inj.mp h12).2
  refine ⟨C, W', D', Z', t, d, ⟨hC, fun i ↦ (hst i).table, fun i ↦ (hst i).demand, fun i ↦ ?_, h7,
    h8, h9, h11⟩, fun i ↦ (hst i).C_mem, hD, hZ, h10⟩
  exact zfNat_injective (h6 i : zfNat.{u} (d (i + 1)) = zfNat (d i + 1))

/-- **Miller forcing has the one-step property** for systems of tests which can be merged, if each
good submodel which contains the parameter satisfies Fatou's lemma. -/
theorem oneStep_miller (hI : T.IsIn M.carrier) (hJ : T.Merges O J)
    (hz : ∀ {θ N : ZFSet.{u}}, Model M.carrier θ N → z ∈ N → T.Mem N → T.Good N →
      O ∈ N ∧ J ∈ N ∧ powersetIn M.carrier (ZFSet.prod grid T.A) ∈ N ∧ FatouAt T N) :
    OneStep M T (millerPoset M.carrier) z := by
  intro θ N D r g c n hθ hθr hθ1 hpow hNe hP hl hzN hT hG hDN hD hrN hgN hint hfree
  have hm : Model M.carrier θ N := ⟨hθ, hθr, hθ1, hNe⟩
  have hQN : Has N (millerPoset M.carrier) := ⟨hP, hl⟩
  have hN := hm.elem.1
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hω := omega_in hm hQN
  have hA := hT.A
  have hW := hT.W
  obtain ⟨hO, hJN, hB, hF⟩ := hz hm hzN hT hG
  obtain ⟨D₀, hD₀, h1, h2, h3, h4⟩ := exists_start_table hm hQN hT hDN hD hgN hint
  obtain ⟨Z, hZN, hZg, hZ⟩ := exists_demand hm hω n c
  have hwN : wide T.A T.W ∈ N :=
    sep_mem_model hm (prod_in hm (grid_in hm hQN) hA) (by have hgr := grid_in hm hQN; bdef hne)
  have hC : apply r (zfNat 0) ∈ (millerPoset M.carrier).P := (hint.below 0).mem_left
  have hCN : apply r (zfNat 0) ∈ N := by
    have hs : ZFSet.omega.{u} ⊆ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
      hm.elem.2.2 hne
    obtain ⟨y, hy, hy'⟩ := hm.pick (hm.section_mem hP hrN (hs (zfNat_mem_omega 0))) ⟨_,
      ZFSet.mem_sep.mpr ⟨hC, pair_apply_mem (isFunction_of_isFunc hint.func)
        ((dom_eq_of_isFunc hint.func).symm ▸ zfNat_mem_omega 0)⟩⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hint.func) (ZFSet.mem_sep.mp hy').2 ▸ hy
  have hZd : Demand (zfNat c) Z := by
    refine ⟨hZg, fun e m h ↦ ?_, fun e he ↦ ?_⟩
    · obtain ⟨he, hm⟩ := ZFSet.pair_mem_prod.mp (hZg h)
      obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact zfNat_mem_iff.mpr ((hZ e m).mp h).1
    · obtain ⟨e, hec, rfl⟩ := mem_zfNat.mp he
      refine ⟨_, zfNat_mem_omega (n e), fun m hm ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      rw [hZ, zfNat_notMem, and_iff_right hec]
  have hst : IsState M.carrier T N ∅ (apply r (zfNat 0)) c (wide T.A T.W) D₀ Z g := by
    refine ⟨hCN, hwN, hD₀, hZN, hgN, hC, (mem_millerP.mp hC).2.2.1, fun t _ ↦
      .inr (ZFSet.empty_subset t), fun e _ ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, fun m a h ↦
        (mem_wide.mp h).2.2.2⟩, h1, h3, hZd, h4, fun x hx a ha ↦ ?_⟩
    obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hZg hx)
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨h5, h6⟩ := (hZ e m).mp hx
    exact apply_eq_of_mem (isFunction_of_isFunc h3.func) ha ▸ hfree e h5 m h6
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hN omega_mem) omega_mem
    (ZFSet.pair_mem_prod.mpr ⟨hP, zfNat_mem_omega 0⟩)
    (isCountableIn_prod hN omega_mem hm.elem.2.1 isCountableIn_omega)
  have hL : States M.carrier (stateSet M.carrier T N) (dats N) :=
    ⟨stateSet_mem hI hN, prod_mem omega_mem (prod_mem hN (prod_mem hN (prod_mem hN hN))),
      ZFSet.sep_subset, fun h ↦ by
        obtain ⟨_, _, _, _, _, -, h⟩ := (mem_stateSet hN).mp h
        exact h.node, fun h ↦ by
        obtain ⟨_, _, _, _, _, -, h⟩ := (mem_stateSet hN).mp h
        exact h.comp⟩
  obtain ⟨q, hq, hrun⟩ := exists_game hL (definable_next hI hN he) (fun k hk v C x hx ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨c, W, D, Z, g, rfl, h⟩ := (mem_stateSet hN).mp hx
    exact exists_next hm hQN hT hG hF hB hen k h)
    ((mem_stateSet hN).mpr ⟨_, _, _, _, _, rfl, hst⟩)
  have hthread (G) (hGg : IsGeneric (millerPoset M.carrier) G) (hqG : q ∈ G) :
      ∃ C W' D' Z' t : ℕ → ZFSet.{u}, ∃ d : ℕ → ℕ,
        Thread T {T.W} (millerPoset M.carrier) G C W' D' Z' t d ∧ (∀ i, C i ∈ N) ∧ D' 0 = D₀ ∧
          Z' 0 = Z ∧ ∀ K ∈ N, ∀ k : ℕ, ∃ i ≥ k, t i = K := by
    obtain ⟨s, h5, h6⟩ := hrun G hGg hqG
    obtain ⟨C, W', D', Z', t, d, h7, h8, h9, h10, h11⟩ := exists_run hN h5 h6 hqG
    refine ⟨C, W', D', Z', t, d, h7, h8, h9, h10, fun K hK k ↦ ?_⟩
    obtain ⟨i, hi, j, -, hj⟩ := exists_task hen hK k
    obtain ⟨j', -, hj'⟩ := h11 i
    exact ⟨i, hi, (ZFSet.pair_inj.mp ((isFunction_of_isFunc hen.1).2 _ _ _ hj' hj)).1⟩
  have hR : ({T.W} : ZFSet.{u}) ∈ N := by
    have := elemSubmodel_upair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hT.W hT.W
    simpa using this
  have hgen : IsNGenericIn M.carrier (millerPoset M.carrier) N q := by
    refine isNGeneric_of_generic hm hQN hq.mem_left fun G hGg hqG X hX hXd ↦ ?_
    obtain ⟨C, W', D', Z', t, d, h, hCN, -, -, ht⟩ := hthread G hGg hqG
    obtain ⟨i, -, rfl⟩ := ht X hX 0
    exact ⟨_, hCN (i + 1), h.mem _, (h.done i).dense hXd⟩
  have hgood : GoodAt T {T.W} (millerPoset M.carrier) N q := by
    refine goodAt_of_generic hm hQN hT hI hR hO hJN hJ (fun G hGg hqG ρ hρ K hK hKt ↦ ?_)
      fun G hGg hqG K hK hKt k ↦ ?_
    · obtain ⟨C, W', D', Z', t, d, h, -, -, -, ht⟩ := hthread G hGg hqG
      obtain ⟨i, -, hi⟩ := ht K hK 0
      exact h.avoid hGg hi hρ hKt
    · obtain ⟨C, W', D', Z', t, d, h, -, -, -, ht⟩ := hthread G hGg hqG
      obtain ⟨i, hik, hi⟩ := ht K hK k
      exact h.catch_ hi hik hKt
  refine ⟨q, hq, hgen, fun G hGg hqG ↦ ⟨goodR_singleton.mp (goodR_of_goodAt hm hpow hQN
    (one_mem_of_has hm hQN) hT hI hR hG.trace hgen hgood hGg hqG), fun e he m hm p hp a ha ↦ ?_⟩⟩
  obtain ⟨C, W', D', Z', t, d, h, -, rfl, rfl, -⟩ := hthread G hGg hqG
  exact h.free hGg 0 ((hZ e m).mpr ⟨he, hm⟩) hp ((h2 p _ (zfNat_mem_iff.mpr he) _ a).mp ha)

end OneStep

end TopologyByExample.Forcing.RandomGuess
