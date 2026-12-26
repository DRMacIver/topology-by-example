/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# The game characterization of strong `γ`-sets

Let `X` be a set of reals with the selection property `S₁({𝒪_n}, Γ)`: from open covers `𝒰_n` such
that every set of at most `n + 1` points is contained in a member of `𝒰_n` one can select members
which form a `γ`-cover. We show that ONE has no winning strategy in the corresponding game.

A strategy of ONE is a tree of open sets. The selection property is applied twice: first to bound
the positions which can occur when TWO always answers with the first set containing a fixed finite
set, and then to choose, for each inning, a finite set to be used by TWO in a whole block of
innings.

The question is due to B. Tsaban, *Strong `γ`-sets and other singular spaces*, Topology Appl. 153
(2005).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Resolved.StrongGamma

variable {X : Type} [TopologicalSpace X]

/-- From open families `𝒰_n` such that every set of at most `n + 1` points lies in a member of
`𝒰_n`, one can select members such that each point is in all but finitely many of them. -/
def Selects (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, ∀ U ∈ 𝒰 n, IsOpen U) →
    (∀ n, ∀ F : Finset X, F.card ≤ n + 1 → ∃ U ∈ 𝒰 n, (F : Set X) ⊆ U) →
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ ∀ x, ∀ᶠ n in atTop, x ∈ U n

variable (E : List ℕ → ℕ → Set X)

/-- The first index of a set at the node `s` which contains `F`. -/
noncomputable def first (s : List ℕ) (F : Finset X) : ℕ := sInf {j | (F : Set X) ⊆ E s j}

/-- The successor of the node `s` on the path of `F`. -/
noncomputable def next (F : Finset X) (s : List ℕ) : List ℕ := first E s F :: s

private abbrev enc (s : List ℕ) : ℕ := Encodable.encode s

private theorem finite_enc (k : ℕ) : {s | enc s ≤ k}.Finite :=
  (finite_Iic k).preimage Encodable.encode_injective.injOn

omit [TopologicalSpace X] in
private theorem length_iterate (F : Finset X) (s : List ℕ) (i : ℕ) :
    ((next E F)^[i] s).length = s.length + i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply', next, List.length_cons, ih, add_assoc]

variable {E}

omit [TopologicalSpace X] in
private theorem subset_first
    (hE : ∀ s, ∀ F : Finset X, F.card ≤ s.length + 1 → ∃ j, (F : Set X) ⊆ E s j)
    {s : List ℕ} {F : Finset X} (hF : F.card ≤ s.length + 1) :
    (F : Set X) ⊆ E s (first E s F) :=
  Nat.sInf_mem (s := {j | (F : Set X) ⊆ E s j}) (hE s F hF)

/-- One function bounds the paths of all finite sets. -/
private theorem exists_bound (hX : Selects X) (hEo : ∀ s j, IsOpen (E s j))
    (hE : ∀ s, ∀ F : Finset X, F.card ≤ s.length + 1 → ∃ j, (F : Set X) ⊆ E s j) :
    ∃ g : ℕ → ℕ, Monotone g ∧ (∀ n, n < g n) ∧ ∀ F : Finset X, ∀ᶠ n in atTop,
      ∀ s, enc s ≤ n → F.card ≤ s.length + 1 → enc (next E F s) ≤ g n := by
  classical
  obtain ⟨O, hO, hx⟩ := hX (fun n => {O | IsOpen O ∧ ∃ q, ∀ s, enc s ≤ n → ∀ F : Finset X,
    (F : Set X) ⊆ O → F.card ≤ s.length + 1 → enc (next E F s) ≤ q}) (fun n U hU => hU.1) (by
    intro n K _
    let O : X → Set X := fun x => ⋂ s ∈ {s | enc s ≤ n}, ⋂ G ∈ {G : Finset X | G ∈ K.powerset},
      {z | x ∈ G → G.card ≤ s.length + 1 → z ∈ E s (first E s G)}
    have hOo : ∀ x, IsOpen (O x) := fun x => by
      refine (finite_enc n).isOpen_biInter fun s _ =>
        (Finset.finite_toSet K.powerset).isOpen_biInter fun G _ => ?_
      by_cases h : x ∈ G ∧ G.card ≤ s.length + 1
      · simpa [h.1, h.2] using hEo s _
      · have : {z : X | x ∈ G → G.card ≤ s.length + 1 → z ∈ E s (first E s G)} = univ :=
          eq_univ_of_forall fun z h1 h2 => absurd ⟨h1, h2⟩ h
        rw [this]
        exact isOpen_univ
    have hOx : ∀ x, x ∈ O x := fun x => by
      simp only [O, mem_iInter]
      exact fun s _ G _ h1 h2 => subset_first hE h2 h1
    have hfin : (⋃ s ∈ {s | enc s ≤ n}, ⋃ G ∈ {G : Finset X | G ∈ K.powerset},
        (fun j => enc (j :: s)) '' Iic (first E s G)).Finite :=
      (finite_enc n).biUnion fun s _ => (Finset.finite_toSet K.powerset).biUnion fun G _ =>
        (finite_Iic _).image _
    obtain ⟨q, hq⟩ := hfin.bddAbove
    refine ⟨⋃ x ∈ K, O x, ⟨isOpen_biUnion fun x _ => hOo x, q, ?_⟩, fun x hx =>
      mem_iUnion₂.2 ⟨x, hx, hOx x⟩⟩
    intro s hs F hF hc
    have h1 : ∀ x : X, ∃ u, x ∈ F → u ∈ K ∧ x ∈ O u := fun x => by
      by_cases hx : x ∈ F
      · obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 (hF hx)
        exact ⟨u, fun _ => ⟨hu, hxu⟩⟩
      · exact ⟨x, fun h => absurd h hx⟩
    choose u hu using h1
    have hG : F.image u ∈ K.powerset := by
      rw [Finset.mem_powerset]
      intro y hy
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
      exact (hu x hx).1
    have hle : first E s F ≤ first E s (F.image u) := by
      refine Nat.sInf_le fun x hx => ?_
      have := (hu x hx).2
      simp only [O, mem_iInter] at this
      exact this s hs _ hG (Finset.mem_image_of_mem u hx) (Finset.card_image_le.trans hc)
    exact hq (mem_biUnion hs (mem_biUnion hG ⟨_, hle, rfl⟩)))
  choose hOo q hq using hO
  refine ⟨fun n => (Finset.range (n + 1)).sup q + n + 1, ?_, fun n => ?_, fun F => ?_⟩
  · intro m n h
    have : (Finset.range (m + 1)).sup q ≤ (Finset.range (n + 1)).sup q :=
      Finset.sup_mono (Finset.range_mono (by omega))
    change (Finset.range (m + 1)).sup q + m + 1 ≤ (Finset.range (n + 1)).sup q + n + 1
    omega
  · change n < (Finset.range (n + 1)).sup q + n + 1
    omega
  · have h1 : ∀ᶠ n in atTop, ∀ x ∈ F, x ∈ O n :=
      (F.eventually_all (p := fun x n => x ∈ O n)).2 fun x _ => hx x
    refine h1.mono fun n hn s hs hc => ?_
    have h2 := hq n s hs F hn hc
    have h3 : q n ≤ (Finset.range (n + 1)).sup q := Finset.le_sup (by simp)
    change _ ≤ (Finset.range (n + 1)).sup q + n + 1
    omega

/-- In a tree of open sets in which every set of at most `|s| + 1` points is contained in one of
the sets at `s`, there is a branch whose sets eventually contain each point. -/
theorem exists_branch (hX : Selects X) (hEo : ∀ s j, IsOpen (E s j))
    (hE : ∀ s, ∀ F : Finset X, F.card ≤ s.length + 1 → ∃ j, (F : Set X) ⊆ E s j) :
    ∃ t : ℕ → List ℕ, ∃ b : ℕ → ℕ, t 0 = [] ∧ (∀ m, t (m + 1) = b m :: t m) ∧
      ∀ x, ∀ᶠ m in atTop, x ∈ E (t m) (b m) := by
  classical
  obtain ⟨g, hg, hgn, hgF⟩ := exists_bound hX hEo hE
  have hle : ∀ n i, n ≤ g^[i] n := fun n i => by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [Function.iterate_succ_apply']
      exact ih.trans (hgn _).le
  -- the bound for the position of a given length on a path
  have hN : ∀ (F : Finset X) (k : ℕ), ∃ N, ∀ n ≥ N, ∀ s, enc s ≤ k → F.card ≤ s.length + 1 →
      ∀ i ≤ n, enc ((next E F)^[i] s) ≤ g^[n] n := by
    intro F k
    obtain ⟨M, hM⟩ := eventually_atTop.1 (hgF F)
    refine ⟨max M k, fun n hn s hs hc i hi => ?_⟩
    have h1 : ∀ i, enc ((next E F)^[i] s) ≤ g^[i] n := fun i => by
      induction i with
      | zero => exact hs.trans ((le_max_right _ _).trans hn)
      | succ i ih =>
        rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
        refine hM _ (((le_max_left _ _).trans hn).trans (hle n i)) _ ih ?_
        rw [length_iterate]
        omega
    refine (h1 i).trans ?_
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [add_comm i d, Function.iterate_add_apply]
    exact hle _ _
  choose N hN using hN
  let L : ℕ → Finset X → ℕ → ℕ := fun n F k => max (N F k) n + 1
  let V : ℕ → Finset X → ℕ → Set X := fun n F k =>
    ⋂ s ∈ {s | enc s ≤ k}, ⋂ i ∈ Iio (L n F k),
      {x | n ≤ s.length → x ∈ E ((next E F)^[i] s) (first E ((next E F)^[i] s) F)}
  have hVo : ∀ n F k, IsOpen (V n F k) := fun n F k => by
    refine (finite_enc k).isOpen_biInter fun s _ => (finite_Iio _).isOpen_biInter fun i _ => ?_
    by_cases h : n ≤ s.length
    · simpa [h] using hEo _ _
    · simp [h]
  obtain ⟨W, hW, hWx⟩ := hX (fun n => {U | ∃ F : Finset X, ∃ k, F.card ≤ n + 1 ∧ g^[n] n ≤ k ∧
      U = V n F k}) (by
        rintro n U ⟨F, k, -, -, rfl⟩
        exact hVo n F k) (by
    intro n F hF
    refine ⟨_, ⟨F, _, hF, le_rfl, rfl⟩, fun x hx => ?_⟩
    simp only [V, mem_iInter]
    intro s _ i _ h
    refine subset_first hE ?_ hx
    rw [length_iterate]
    omega)
  choose F k hF hk hWV using hW
  -- the branch, with the beginning of the current block
  let st : ℕ → List ℕ × ℕ := fun m => Nat.rec ([], 0) (fun m p =>
    (next E (F p.2) p.1, if m + 1 = L p.2 (F p.2) (k p.2) then m + 1 else p.2)) m
  have hs1 : ∀ m, (st (m + 1)).1 = next E (F (st m).2) (st m).1 := fun m => rfl
  have hs2 : ∀ m, (st (m + 1)).2 = if m + 1 = L (st m).2 (F (st m).2) (k (st m).2) then m + 1
    else (st m).2 := fun m => rfl
  have hinv : ∀ m, (st m).2 ≤ m ∧ m < L (st m).2 (F (st m).2) (k (st m).2) ∧
      ∃ s, s.length = (st m).2 ∧ enc s ≤ k (st m).2 ∧
        (st m).1 = (next E (F (st m).2))^[m - (st m).2] s := by
    intro m
    induction m with
    | zero => exact ⟨le_rfl, Nat.succ_pos _, [], rfl, by simp [enc], rfl⟩
    | succ m ih =>
      obtain ⟨h1, h2, s, hs, hsk, hst⟩ := ih
      by_cases h : m + 1 = L (st m).2 (F (st m).2) (k (st m).2)
      · have h3 : (st (m + 1)).2 = m + 1 := by rw [hs2, ite_eq_left h]
        rw [h3]
        have h4 : (st (m + 1)).1 = (next E (F (st m).2))^[m + 1 - (st m).2] s := by
          rw [hs1, hst, ← Function.iterate_succ_apply' (next E (F (st m).2)), Nat.succ_sub h1]
        refine ⟨le_rfl, by simp only [L]; omega, (st (m + 1)).1, ?_, ?_, by simp⟩
        · rw [h4, length_iterate, hs]
          omega
        · refine le_trans ?_ (hk (m + 1))
          rw [h4]
          refine hN _ _ _ ?_ _ hsk ((hF _).trans (by rw [hs])) _ (by omega)
          simp only [L] at h
          omega
      · have h3 : (st (m + 1)).2 = (st m).2 := by rw [hs2, ite_eq_right h]
        rw [h3]
        refine ⟨by omega, by omega, s, hs, hsk, ?_⟩
        rw [hs1, hst, ← Function.iterate_succ_apply' (next E (F (st m).2)), Nat.succ_sub h1]
  have hmono : Monotone fun m => (st m).2 := monotone_nat_of_le_succ fun m => by
    change (st m).2 ≤ (st (m + 1)).2
    rw [hs2]
    split_ifs
    · exact (hinv m).1.trans (Nat.le_succ m)
    · exact le_rfl
  have htend : Tendsto (fun m => (st m).2) atTop atTop := by
    refine tendsto_atTop_atTop_of_monotone hmono fun n => ?_
    by_contra hne
    push Not at hne
    obtain ⟨a, ha⟩ := (finite_Iio n).bddAbove
    have hbdd : BddAbove (range fun m => (st m).2) := ⟨n, by
      rintro _ ⟨m, rfl⟩
      exact (hne m).le⟩
    obtain ⟨m, hm⟩ := Nat.sSup_mem (range_nonempty _) hbdd
    have hm' : ∀ j, m ≤ j → (st j).2 = (st m).2 := fun j hj =>
      le_antisymm ((le_csSup hbdd (mem_range_self j)).trans hm.ge) (hmono hj)
    have h1 := (hinv (max m (L (st m).2 (F (st m).2) (k (st m).2)))).2.1
    rw [hm' _ (le_max_left _ _)] at h1
    exact absurd h1 (le_max_right _ _).not_gt
  refine ⟨fun m => (st m).1, fun m => first E (st m).1 (F (st m).2), rfl, fun m => rfl, ?_⟩
  intro x
  refine (htend.eventually (hWx x)).mono fun m hm => ?_
  obtain ⟨h1, h2, s, hs, hsk, hst⟩ := hinv m
  rw [hWV] at hm
  simp only [V, mem_iInter] at hm
  have h3 := hm s hsk (m - (st m).2) (mem_Iio.2 (by omega)) hs.ge
  rw [← hst] at h3
  exact h3

omit [TopologicalSpace X] in
private theorem exists_tuple (F : Finset X) {n : ℕ} (hF : F.card ≤ n) (y : X) :
    ∃ v : Fin n → X, (F : Set X) ⊆ range v := by
  classical
  refine ⟨fun i => if h : i.val < F.card then F.equivFin.symm ⟨i.val, h⟩ else y, fun x hx => ?_⟩
  refine ⟨⟨F.equivFin ⟨x, hx⟩, (F.equivFin ⟨x, hx⟩).isLt.trans_le hF⟩, ?_⟩
  simp

private theorem exists_enum [SecondCountableTopology X] [Nonempty X] {n : ℕ} {𝒰 : Set (Set X)}
    (ho : ∀ U ∈ 𝒰, IsOpen U)
    (h𝒰 : ∀ F : Finset X, F.card ≤ n + 1 → ∃ U ∈ 𝒰, (F : Set X) ⊆ U) :
    ∃ e : ℕ → Set X, (∀ j, e j ∈ 𝒰) ∧
      ∀ F : Finset X, F.card ≤ n + 1 → ∃ j, (F : Set X) ⊆ e j := by
  classical
  obtain ⟨T, hT, hTU⟩ := TopologicalSpace.isOpen_iUnion_countable
    (fun U : 𝒰 => Set.univ.pi fun _ : Fin (n + 1) => U.val)
    fun U => isOpen_set_pi finite_univ fun _ _ => ho _ U.property
  have hcov : ∀ F : Finset X, F.card ≤ n + 1 → ∃ U ∈ T, (F : Set X) ⊆ U.val := fun F hF => by
    obtain ⟨v, hv⟩ := exists_tuple F hF (Classical.arbitrary X)
    obtain ⟨U, hU, hUv⟩ := h𝒰 (Finset.univ.image v)
      (Finset.card_image_le.trans (by simp))
    have h1 : v ∈ ⋃ U : 𝒰, Set.univ.pi fun _ : Fin (n + 1) => U.val :=
      mem_iUnion.2 ⟨⟨U, hU⟩, fun i _ => hUv (by simp)⟩
    rw [← hTU] at h1
    obtain ⟨W, hW, hvW⟩ := mem_iUnion₂.1 h1
    refine ⟨W, hW, hv.trans ?_⟩
    rintro _ ⟨i, rfl⟩
    exact hvW i (mem_univ i)
  obtain ⟨U0, hU0, -⟩ := hcov ∅ (by simp)
  obtain ⟨e, he⟩ := hT.exists_eq_range ⟨U0, hU0⟩
  refine ⟨fun j => (e j).val, fun j => (e j).property, fun F hF => ?_⟩
  obtain ⟨U, hU, hFU⟩ := hcov F hF
  rw [he] at hU
  obtain ⟨j, rfl⟩ := hU
  exact ⟨j, hFU⟩

/-- The covers used by ONE in the inning `n`. -/
private abbrev Cov (X : Type) [TopologicalSpace X] (n : ℕ) : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰 ∧ univ ∉ 𝒰 ∧
    ∀ F : Finset X, F.card ≤ n + 1 → ∃ U ∈ 𝒰, (F : Set X) ⊆ U}

private theorem selects [T1Space X] [Infinite X]
    (h : ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ Cov X n) →
      ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ range U ∈ gammaCovers X) : Selects X := by
  classical
  intro 𝒰 ho h𝒰
  let y := Infinite.natEmbedding X
  let 𝒲 : ℕ → Set (Set X) := fun m => {W | ∃ U ∈ 𝒰 (2 * m), ∃ U' ∈ 𝒰 (2 * m + 1), ∃ i, m ≤ i ∧
    W = (U ∩ U') \ {y i} ∧ ∀ j < m, y j ∈ W}
  have hsub : ∀ m, ∀ F : Finset X, F.card ≤ m + 1 → ∃ W ∈ 𝒲 m, (F : Set X) ⊆ W := by
    intro m F hF
    let G := F ∪ (Finset.range m).image y
    have hG : G.card ≤ 2 * m + 1 := by
      refine (Finset.card_union_le _ _).trans ?_
      have := (Finset.card_image_le (s := Finset.range m) (f := y))
      rw [Finset.card_range] at this
      omega
    obtain ⟨U, hU, hGU⟩ := h𝒰 (2 * m) G hG
    obtain ⟨U', hU', hGU'⟩ := h𝒰 (2 * m + 1) G (hG.trans (by omega))
    have hi : ∃ i, m ≤ i ∧ y i ∉ F := by
      by_contra hne
      push Not at hne
      exact (Ici_infinite m).mono (fun i hi => hne i hi)
        ((F.finite_toSet).preimage y.injective.injOn)
    obtain ⟨i, hmi, hi⟩ := hi
    refine ⟨_, ⟨U, hU, U', hU', i, hmi, rfl, fun j hj => ?_⟩, fun x hx => ?_⟩
    · have hjG : y j ∈ G :=
        Finset.mem_union_right _ (Finset.mem_image_of_mem y (Finset.mem_range.2 hj))
      refine ⟨⟨hGU hjG, hGU' hjG⟩, fun h => ?_⟩
      have := y.injective h
      omega
    · have hxG : x ∈ G := Finset.mem_union_left _ hx
      refine ⟨⟨hGU hxG, hGU' hxG⟩, ?_⟩
      rintro rfl
      exact hi hx
  have huniv : ∀ m, univ ∉ 𝒲 m := by
    rintro m ⟨U, -, U', -, i, -, h, -⟩
    exact (h.le (mem_univ (y i))).2 rfl
  have hcov : ∀ m, 𝒲 m ∈ Cov X m := fun m => by
    refine ⟨⟨⟨?_, fun x => ?_, huniv m⟩, ?_⟩, huniv m, hsub m⟩
    · obtain ⟨W, hW, -⟩ := hsub m ∅ (by simp)
      exact ⟨W, hW⟩
    · obtain ⟨W, hW, h⟩ := hsub m {x} (by simp)
      exact ⟨W, hW, h (by simp)⟩
    · rintro W ⟨U, hU, U', hU', i, -, rfl, -⟩
      exact ((ho _ U hU).inter (ho _ U' hU')).sdiff isClosed_singleton
  obtain ⟨W, hW, hγ⟩ := h 𝒲 hcov
  have hfib : ∀ x, {m | x ∉ W m}.Finite := by
    intro x
    have h1 := hγ.2.finite_missing x
    refine Finite.preimage' (f := W) h1 (fun V hV => ?_) |>.subset fun m hm =>
      ⟨mem_range_self m, hm⟩
    obtain ⟨⟨m, rfl⟩, -⟩ := hV
    obtain ⟨U, -, U', -, i, -, h2, -⟩ := hW m
    refine (finite_Iic i).subset fun m' hm' => ?_
    by_contra hlt
    obtain ⟨-, -, -, -, -, -, -, h3⟩ := hW m'
    have h4 := h3 i (not_le.1 hlt)
    rw [show W m' = W m from hm', h2] at h4
    exact h4.2 rfl
  choose U hU U' hU' i _ hWU _ using hW
  refine ⟨fun n => if n % 2 = 0 then U (n / 2) else U' (n / 2), fun n => ?_, fun x => ?_⟩
  · beta_reduce
    split_ifs with hn
    · have := hU (n / 2)
      rwa [show 2 * (n / 2) = n by omega] at this
    · have := hU' (n / 2)
      rwa [show 2 * (n / 2) + 1 = n by omega] at this
  · have h1 : ∀ᶠ m in atTop, x ∈ W m := by
      rw [← Nat.cofinite_eq_atTop]
      exact hfib x
    have h2 : Tendsto (fun n : ℕ => n / 2) atTop atTop :=
      Nat.tendsto_div_const_atTop two_ne_zero
    refine (h2.eventually h1).mono fun n hn => ?_
    rw [hWU] at hn
    beta_reduce
    split_ifs
    · exact hn.1.1
    · exact hn.1.2

private theorem not_oneWins [T1Space X] [SecondCountableTopology X]
    (h : ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ Cov X n) →
      ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ range U ∈ gammaCovers X) :
    ¬ OneWinsG1Seq (Cov X) (gammaCovers X) := by
  classical
  rintro ⟨σ, hσ, hwin⟩
  obtain hfin | hinf := finite_or_infinite X
  · have := Fintype.ofFinite X
    obtain ⟨-, h1, h2⟩ := hσ (Fintype.card X) fun _ => ∅
    obtain ⟨U, hU, hUs⟩ := h2 Finset.univ (by simp)
    rw [Finset.coe_univ, univ_subset_iff] at hUs
    exact h1 (hUs ▸ hU)
  have henum : ∀ n (p : Fin n → Set X), ∃ e : ℕ → Set X, (∀ j, e j ∈ σ n p) ∧
      ∀ F : Finset X, F.card ≤ n + 1 → ∃ j, (F : Set X) ⊆ e j := fun n p =>
    exists_enum (hσ n p).1.isOpen (hσ n p).2.2
  choose e he heF using henum
  -- the history of a node
  let H : List ℕ → ℕ → Set X := fun s => List.rec (fun _ => ∅) (fun j s ih =>
    Function.update ih s.length (e s.length (fun i => ih i) j)) s
  have hH : ∀ j s, H (j :: s) = Function.update (H s) s.length
      (e s.length (fun i => H s i) j) := fun j s => rfl
  obtain ⟨t, b, ht0, ht, hb⟩ := exists_branch (E := fun s => e s.length fun i => H s i)
    (selects h) (fun s j => (hσ _ _).1.isOpen _ (he _ _ _)) (fun s => heF _ _)
  let T : ℕ → Set X := fun m => e (t m).length (fun i => H (t m) i) (b m)
  have hlen : ∀ m, (t m).length = m := fun m => by
    induction m with
    | zero => rw [ht0, List.length_nil]
    | succ m ih => rw [ht, List.length_cons, ih]
  have hHT : ∀ m, ∀ i < m, H (t m) i = T i := fun m => by
    induction m with
    | zero => exact fun i hi => absurd hi (Nat.not_lt_zero i)
    | succ m ih =>
      intro i hi
      rw [ht, hH]
      rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with h1 | rfl
      · rw [Function.update_of_ne (by rw [hlen]; exact h1.ne), ih i h1]
      · have h2 : ∀ l (v : Set X), l = i → Function.update (H (t i)) l v i = v := by
          rintro l v rfl
          exact Function.update_self ..
        exact h2 _ _ (hlen i)
  have hTσ : ∀ n, T n ∈ σ n fun i => T i.val := fun n => by
    have h1 : ∀ l (p : ℕ → Set X), l = n → e l (fun i => p i) (b n) ∈ σ n fun i => p i := by
      rintro l p rfl
      exact he _ _ _
    have h2 := h1 _ (H (t n)) (hlen n)
    have h3 : (fun i : Fin n => H (t n) i) = fun i : Fin n => T i.val :=
      funext fun i => hHT n i i.isLt
    rwa [h3] at h2
  have hne : ∀ n, T n ≠ univ := fun n h1 => (hσ n _).2.1 (h1 ▸ hTσ n)
  have hinf : (range T).Infinite := by
    intro hf
    obtain ⟨V, hV⟩ : ∃ V, {n | T n = V}.Infinite := by
      by_contra hno
      push Not at hno
      refine infinite_univ (α := ℕ) ((hf.biUnion fun V _ => hno V).subset fun n _ => ?_)
      exact mem_biUnion (mem_range_self n) rfl
    obtain ⟨n, hn⟩ := hV.nonempty
    refine hne n (eq_univ_of_forall fun x => ?_)
    obtain ⟨m, hm, hxm⟩ := ((Nat.frequently_atTop_iff_infinite.2 hV).and_eventually (hb x)).exists
    rw [show T n = T m from hn.trans hm.symm]
    exact hxm
  have hnu : univ ∉ range T := by
    rintro ⟨n, hn⟩
    exact hne n hn
  have hcov : IsOpenCover (range T) := by
    refine ⟨⟨range_nonempty T, fun x => ?_, hnu⟩, ?_⟩
    · obtain ⟨m, hm⟩ := (hb x).exists
      exact ⟨T m, mem_range_self m, hm⟩
    · rintro _ ⟨n, rfl⟩
      exact (hσ _ _).1.isOpen _ (hTσ n)
  refine hwin T hTσ ⟨hcov, hcov.toIsCover, hinf, fun x => ?_⟩
  have h1 : {m | x ∉ T m}.Finite := by
    have := hb x
    rw [← Nat.cofinite_eq_atTop] at this
    exact this
  refine (h1.image T).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, hm, rfl⟩

/-- For a set of reals with the property `S₁({𝒪_n}, Γ)`, ONE has no winning strategy in the
corresponding game. -/
theorem op1318 : TsabanStrongGammaSetGameEquivalence := fun _ h => not_oneWins h

end TopologyByExample.OpenProblems.Resolved.StrongGamma
