/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean
import TopologyByExample.Spaces.CubeBeta.Exclusion.Tower

/-!
# TBE-OP-4957: a normal separable ℝ-factorizable group which is not Lindelöf

There is, in ZFC, a normal separable ℝ-factorizable Hausdorff topological group of countable
extent which is not Lindelöf.

The group is the free Boolean group on a Franklin–Rajagopalan space `X` built on a tower of length
`𝔱`. The one-point compactification `K = X ∪ {∞}` is realised directly inside a Cantor cube. The
free Boolean group `L` on `K`, with the topology final for the word maps, is a σ-compact
topological group, and the elements not using the letter `∞` form the required subgroup `G`.
The proof notes used for this file attribute the construction of the group to K. P. Hart and
J. van Mill (1985, Example 3.3); that paper was not consulted here, and the argument below is
self-contained apart from library facts on towers, on free Boolean groups and Tkachenko's theorem
that Lindelöf groups are ℝ-factorizable.

The single combinatorial fact needed is that if `E` is closed in `G` and `z` lies in the closure of
`E` outside `G`, then replacing the letter `∞` of `z` by the `λ`-th limit point of `X` gives an
element of `E` for unboundedly many `λ`. It yields normality of `G` and the extension of every
continuous real function on `G` to `L`, and `L` is ℝ-factorizable since it is Lindelöf.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace
open Cardinal hiding univ
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4957

noncomputable section

/-! ### The tower -/

private abbrev I : Type := towerLength.ToType

private theorem hI : Sapirovskii.IsRegularIndex I := CubeBeta.tower_regular_index

private theorem exists_gt_of_countable (s : Set I) (hs : s.Countable) : ∃ b, ∀ a ∈ s, a < b :=
  hI.exists_gt s ((mk_le_aleph0_iff.2 hs.to_subtype).trans_lt hI.aleph0_lt)

private theorem exists_above (a : I) : ∃ b, a < b := by
  obtain ⟨b, hb⟩ := exists_gt_of_countable {a} (countable_singleton a)
  exact ⟨b, hb a rfl⟩

private instance : NoMaxOrder I := ⟨exists_above⟩

private instance : Nonempty I := by
  have : #I ≠ 0 := (aleph0_pos.trans hI.aleph0_lt).ne'
  exact mk_ne_zero_iff.1 this

private noncomputable def next (a : I) : I := wellFounded_lt.min {b | a < b} (exists_above a)

private theorem lt_next (a : I) : a < next a := wellFounded_lt.min_mem {b | a < b} (exists_above a)

private theorem next_le {a b : I} (h : a < b) : next a ≤ b :=
  not_lt.1 (wellFounded_lt.not_lt_min {b | a < b} h)

private noncomputable def A (a : I) : Set ℕ := (tower (next a))ᶜ

private theorem A_mono {a b : I} (h : a ≤ b) : (A a \ A b).Finite := by
  have h' : next a ≤ next b := next_le (h.trans_lt (lt_next b))
  have := isTower_tower.almostSubset_of_le h'
  unfold AlmostSubset at this
  simpa only [A, compl_sdiff_compl] using this

private theorem A_strict {a b : I} (h : a < b) : (A b \ A a).Infinite := by
  have h' : next a < next b := (next_le h).trans_lt (lt_next b)
  simpa only [A, compl_sdiff_compl] using isTower_tower.infinite_sdiff_of_lt h'

private theorem A_infinite (a : I) : (A a).Infinite := by
  have h : tower a \ tower (next a) ⊆ A a := fun n hn => by exact hn.right
  exact (isTower_tower.infinite_sdiff_of_lt (lt_next a)).mono h

private theorem A_max (S : Set ℕ) (hS : S.Infinite) : ∃ a, (S ∩ A a).Infinite := by
  obtain ⟨i, hi⟩ := isTower_tower.exists_not_almostSubset S hS
  refine ⟨i, fun hf => hi ?_⟩
  have h1 := isTower_tower.almostSubset_of_le (lt_next i).le
  unfold AlmostSubset at h1 ⊢
  refine (hf.union h1).subset fun n hn => ?_
  by_cases h : n ∈ tower (next i)
  · exact Or.inr ⟨h, hn.2⟩
  · exact Or.inl ⟨hn.1, h⟩

/-! ### Limits of increasing sequences in the index order -/

private def Conv (f : ℕ → I) (l : I) : Prop := Monotone f ∧ ∀ b, l ≤ b ↔ ∀ n, f n ≤ b

private theorem exists_conv (f : ℕ → I) (hf : Monotone f) : ∃ l, Conv f l := by
  obtain ⟨b, hb⟩ := exists_gt_of_countable (range f) (countable_range f)
  have hne : {c | ∀ n, f n ≤ c}.Nonempty := ⟨b, fun n => (hb _ (mem_range_self n)).le⟩
  refine ⟨wellFounded_lt.min _ hne, hf, fun c => ⟨fun h n => ?_, fun h => ?_⟩⟩
  · exact (wellFounded_lt.min_mem _ hne n).trans h
  · exact not_lt.1 (wellFounded_lt.not_lt_min {c | ∀ n, f n ≤ c} h)

private theorem Conv.le {f : ℕ → I} {l : I} (h : Conv f l) (n : ℕ) : f n ≤ l :=
  (h.2 l).1 le_rfl n

/-- Two sequences interleaved above `b₀` have a common limit. -/
private theorem interleave (p q : I → I) (hp : ∀ b, b < p b) (hq : ∀ b, b < q b) (b₀ : I) :
    ∃ l, b₀ < l ∧ ∃ β : ℕ → I, Conv (fun n => p (β n)) l ∧ Conv (fun n => q (β n)) l := by
  have hr : ∀ b, ∃ c, p b < c ∧ q b < c := fun b => by
    obtain ⟨c, hc⟩ := exists_gt_of_countable {p b, q b} (toFinite _).countable
    exact ⟨c, hc _ (mem_insert _ _), hc _ (mem_insert_of_mem _ rfl)⟩
  choose r hrp hrq using hr
  let β : ℕ → I := fun n => r^[n] b₀
  have hβ : ∀ n, β (n + 1) = r (β n) := fun n => iterate_succ_apply' r n b₀
  have hpm : Monotone fun n => p (β n) := monotone_nat_of_le_succ fun n =>
    ((hrp (β n)).trans ((hβ n) ▸ hp (β (n + 1)))).le
  have hqm : Monotone fun n => q (β n) := monotone_nat_of_le_succ fun n =>
    ((hrq (β n)).trans ((hβ n) ▸ hq (β (n + 1)))).le
  obtain ⟨l, hl⟩ := exists_conv _ hpm
  refine ⟨l, (hp b₀).trans_le (hl.le 0), β, hl, hqm, fun c => ⟨fun h n => ?_, fun h => ?_⟩⟩
  · have h1 : q (β n) < p (β (n + 1)) := (hrq (β n)).trans ((hβ n) ▸ hp (β (n + 1)))
    exact h1.le.trans ((hl.le (n + 1)).trans h)
  · have h1 : ∀ n, p (β n) < q (β (n + 1)) := fun n =>
      (hrp (β n)).trans ((hβ n) ▸ hq (β (n + 1)))
    exact (hl.2 c).2 fun n => (h1 n).le.trans (h (n + 1))

/-- A function which is sequentially continuous along increasing sequences is eventually
constant. -/
private theorem eventually_const (h : I → ℝ)
    (hc : ∀ f l, Conv f l → Tendsto (h ∘ f) atTop (𝓝 (h l))) :
    ∃ c, ∀ᶠ a in atTop, h a = c := by
  have key : ∀ ε > (0 : ℝ), ∃ b, ∀ x y, b < x → b < y → dist (h x) (h y) < ε := by
    intro ε hε
    by_contra! hn
    choose p q hp hq hd using hn
    obtain ⟨l, -, β, h1, h2⟩ := interleave p q hp hq (Classical.arbitrary I)
    have := (hc _ _ h1).dist (hc _ _ h2)
    rw [dist_self] at this
    have := ge_of_tendsto' this fun n => hd (β n)
    linarith
  choose b hb using fun n : ℕ => key (1 / (n + 1)) Nat.one_div_pos_of_nat
  obtain ⟨c, hc'⟩ := exists_gt_of_countable (range b) (countable_range b)
  obtain ⟨d, hd⟩ := exists_above c
  refine ⟨h d, (eventually_gt_atTop c).mono fun x hx => ?_⟩
  by_contra hne
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 hne)
  have h1 := hc' _ (mem_range_self n)
  exact (lt_irrefl _) (hn.trans (hb n x d (h1.trans hx) (h1.trans hd)))

/-! ### The compact space `K` -/

private def IsPoint (p : (ℕ → Bool) × (I → Bool)) : Prop :=
  (∀ n m, p.1 n = true → p.1 m = true → n = m) ∧
  (∀ n a, p.1 n = true → (p.2 a = true ↔ n ∈ A a)) ∧
  (∀ a b, a ≤ b → p.2 a = true → p.2 b = true ∨ ∃ n ∈ A a \ A b, p.1 n = true)

private abbrev K : Type := {p : (ℕ → Bool) × (I → Bool) // IsPoint p}

private theorem isClosed_isPoint : IsClosed {p | IsPoint p} := by
  have hu : ∀ n, IsClopen {p : (ℕ → Bool) × (I → Bool) | p.1 n = true} := fun n =>
    (isClopen_discrete {true}).preimage ((continuous_apply n).comp continuous_fst)
  have hv : ∀ a, IsClopen {p : (ℕ → Bool) × (I → Bool) | p.2 a = true} := fun a =>
    (isClopen_discrete {true}).preimage ((continuous_apply a).comp continuous_snd)
  simp only [IsPoint, ofPred_and, ofPred_forall]
  refine IsClosed.inter ?_ (IsClosed.inter ?_ ?_)
  · refine isClosed_iInter fun n => isClosed_iInter fun m => ?_
    exact isClosed_imp (hu n).isOpen (isClosed_imp (hu m).isOpen isClosed_const)
  · refine isClosed_iInter fun n => isClosed_iInter fun a => ?_
    refine isClosed_imp (hu n).isOpen ?_
    by_cases h : n ∈ A a
    · simpa only [h, iff_true] using (hv a).isClosed
    · simp only [h, iff_false]
      exact (hv a).compl.isClosed
  · refine isClosed_iInter fun a => isClosed_iInter fun b => isClosed_iInter fun hab => ?_
    refine isClosed_imp (hv a).isOpen ?_
    rw [ofPred_or]
    refine (hv b).isClosed.union ?_
    have : {p : (ℕ → Bool) × (I → Bool) | ∃ n ∈ A a \ A b, p.1 n = true} =
        ⋃ n ∈ A a \ A b, {p | p.1 n = true} := by
      ext p
      simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
    rw [this]
    exact (A_mono hab).isClosed_biUnion fun n _ => (hu n).isClosed

private instance : CompactSpace K :=
  isCompact_iff_compactSpace.1 isClosed_isPoint.isCompact

private def top : K :=
  ⟨(fun _ => false, fun _ => false), by
    refine ⟨?_, ?_, ?_⟩ <;> simp⟩

private def nat (n : ℕ) : K :=
  ⟨(fun m => decide (m = n), fun a => open Classical in decide (n ∈ A a)), by
    refine ⟨?_, ?_, ?_⟩
    · intro i j hi hj
      simp only [decide_eq_true_eq] at hi hj
      rw [hi, hj]
    · intro m a hm
      simp only [decide_eq_true_eq] at hm ⊢
      rw [hm]
    · intro a b _ ha
      simp only [decide_eq_true_eq] at ha ⊢
      by_cases h : n ∈ A b
      · exact Or.inl h
      · exact Or.inr ⟨n, ⟨ha, h⟩, rfl⟩⟩

private def ord (g : I) : K :=
  ⟨(fun _ => false, fun a => decide (g ≤ a)), by
    refine ⟨by simp, by simp, fun a b hab ha => Or.inl ?_⟩
    simp only [decide_eq_true_eq] at ha ⊢
    exact ha.trans hab⟩

open Classical in
private theorem eq_nat {k : K} {n : ℕ} (h : k.val.1 n = true) : k = nat n := by
  refine Subtype.ext (Prod.ext (funext fun m => ?_) (funext fun a => ?_))
  · change k.val.1 m = decide (m = n)
    rw [Bool.eq_iff_iff, decide_eq_true_eq]
    exact ⟨fun hm => k.property.1 m n hm h, fun e => e ▸ h⟩
  · rw [Bool.eq_iff_iff]
    change _ ↔ decide (n ∈ A a) = true
    rw [decide_eq_true_eq]
    exact k.property.2.1 n a h

private theorem cases_K (k : K) : (∃ n, k = nat n) ∨ (∃ g, k = ord g) ∨ k = top := by
  by_cases h : ∃ n, k.val.1 n = true
  · obtain ⟨n, hn⟩ := h
    exact Or.inl ⟨n, eq_nat hn⟩
  have hu : ∀ n, k.val.1 n = false := fun n => by simpa using fun hn => h ⟨n, hn⟩
  right
  by_cases hv : ∃ a, k.val.2 a = true
  · left
    have hne : {a | k.val.2 a = true}.Nonempty := hv
    refine ⟨wellFounded_lt.min _ hne, Subtype.ext (Prod.ext (funext hu) (funext fun a => ?_))⟩
    change k.val.2 a = decide (wellFounded_lt.min _ hne ≤ a)
    rw [Bool.eq_iff_iff, decide_eq_true_eq]
    constructor
    · intro ha
      exact not_lt.1 (wellFounded_lt.not_lt_min {a | k.val.2 a = true} ha)
    · intro ha
      refine (k.property.2.2 _ a ha (wellFounded_lt.min_mem _ hne)).resolve_right ?_
      rintro ⟨n, -, hn⟩
      exact h ⟨n, hn⟩
  · right
    refine Subtype.ext (Prod.ext (funext hu) (funext fun a => ?_))
    change k.val.2 a = false
    simpa using fun ha => hv ⟨a, ha⟩

private theorem ord_ne_top (g : I) : ord g ≠ top := fun h => by
  have := congrArg (fun k : K => k.val.2 g) h
  simp [ord, top] at this

private theorem nat_ne_top (n : ℕ) : nat n ≠ top := fun h => by
  have := congrArg (fun k : K => k.val.1 n) h
  simp [nat, top] at this

private def coord : ℕ ⊕ I → K → Bool :=
  Sum.elim (fun n k => k.val.1 n) (fun a k => k.val.2 a)

private theorem continuous_coord (t : ℕ ⊕ I) : Continuous (coord t) := by
  rcases t with n | a
  · exact (continuous_apply n).comp (continuous_fst.comp continuous_subtypeVal)
  · exact (continuous_apply a).comp (continuous_snd.comp continuous_subtypeVal)

private theorem isClopen_coord (t : ℕ ⊕ I) (b : Bool) : IsClopen {k : K | coord t k = b} :=
  (isClopen_discrete {b}).preimage (continuous_coord t)

private theorem tendsto_K {β : Type*} {l : Filter β} {f : β → K} {x : K}
    (h : ∀ t, ∀ᶠ b in l, coord t (f b) = coord t x) : Tendsto f l (𝓝 x) := by
  rw [tendsto_subtype_rng, Prod.tendsto_iff, tendsto_pi_nhds, tendsto_pi_nhds]
  refine ⟨fun n => ?_, fun a => ?_⟩
  · rw [nhds_discrete, tendsto_pure]
    exact h (.inl n)
  · rw [nhds_discrete, tendsto_pure]
    exact h (.inr a)

private theorem tendsto_ord_conv {f : ℕ → I} {l : I} (h : Conv f l) :
    Tendsto (fun n => ord (f n)) atTop (𝓝 (ord l)) := by
  refine tendsto_K fun t => ?_
  rcases t with n | a
  · exact Eventually.of_forall fun _ => rfl
  change ∀ᶠ n in atTop, decide (f n ≤ a) = decide (l ≤ a)
  by_cases ha : l ≤ a
  · exact Eventually.of_forall fun n => by
      rw [decide_eq_true ha, decide_eq_true ((h.le n).trans ha)]
  · have : ∃ m, a < f m := by
      by_contra! hn
      exact ha ((h.2 a).2 hn)
    obtain ⟨m, hm⟩ := this
    filter_upwards [eventually_ge_atTop m] with n hn
    rw [decide_eq_false ha, decide_eq_false (not_le.2 (hm.trans_le (h.1 hn)))]

private theorem tendsto_ord_top : Tendsto ord atTop (𝓝 top) := by
  refine tendsto_K fun t => ?_
  rcases t with n | a
  · exact Eventually.of_forall fun _ => rfl
  filter_upwards [eventually_gt_atTop a] with g hg
  change decide (g ≤ a) = false
  exact decide_eq_false (not_le.2 hg)

/-! ### Sequential compactness away from the point at infinity -/

open Classical in
private theorem seq_nat (n : ℕ → ℕ) :
    ∃ y ≠ top, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (fun k => nat (n (φ k))) atTop (𝓝 y) := by
  by_cases hfin : (range n).Finite
  · have : ∃ m, ∃ᶠ k in atTop, n k = m := by
      by_contra! hn
      have : ∀ᶠ k in atTop, ∀ m ∈ range n, n k ≠ m :=
        (eventually_all_finite hfin).2 fun m _ => hn m
      obtain ⟨k, hk⟩ := this.exists
      exact hk _ (mem_range_self k) rfl
    obtain ⟨m, hm⟩ := this
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop hm
    refine ⟨nat m, nat_ne_top m, φ, hφ, ?_⟩
    simp only [h]
    exact tendsto_const_nhds
  obtain ⟨a, ha⟩ := A_max _ hfin
  have hne : {a | (range n ∩ A a).Infinite}.Nonempty := ⟨a, ha⟩
  let c := wellFounded_lt.min _ hne
  have hc : (range n ∩ A c).Infinite := wellFounded_lt.min_mem _ hne
  have hmin : ∀ b < c, (range n ∩ A b).Finite := fun b hb => by
    by_contra h
    exact wellFounded_lt.not_lt_min {a | (range n ∩ A a).Infinite} h hb
  have hfreq : ∀ N, ∃ k > N, n k ∈ A c ∧ ∀ j ≤ N, n j < n k := by
    intro N
    have hbad : (n '' Iic N ∪ ⋃ j ∈ Iic N, Iic (n j)).Finite :=
      ((finite_Iic N).image n).union ((finite_Iic N).biUnion fun j _ => finite_Iic (n j))
    obtain ⟨_, ⟨⟨k, rfl⟩, hk⟩, hk'⟩ := (hc.sdiff hbad).nonempty
    refine ⟨k, ?_, hk, fun j hj => ?_⟩
    · by_contra h
      exact hk' (Or.inl ⟨k, not_lt.1 h, rfl⟩)
    · by_contra h
      exact hk' (Or.inr (mem_biUnion (mem_Iic.2 hj) (not_lt.1 h)))
  choose next' hgt hmem hbig using hfreq
  let φ : ℕ → ℕ := fun k => next' (next'^[k] 0)
  have hφs : ∀ k, φ (k + 1) = next' (φ k) := fun k => by
    simp only [φ, iterate_succ_apply']
  have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun k => hφs k ▸ hgt (φ k)
  have hnm : StrictMono fun k => n (φ k) := strictMono_nat_of_lt_succ fun k =>
    hφs k ▸ hbig (φ k) _ le_rfl
  refine ⟨ord c, ord_ne_top c, φ, hφ, tendsto_K fun t => ?_⟩
  rcases t with m | b
  · filter_upwards [hnm.tendsto_atTop.eventually_gt_atTop m] with k hk
    change decide (m = n (φ k)) = false
    exact decide_eq_false hk.ne
  have hin : ∀ k, n (φ k) ∈ A c := fun k => hmem _
  have hinj : Tendsto (fun k => n (φ k)) atTop cofinite := by
    rw [← Nat.cofinite_eq_atTop]
    exact hnm.injective.tendsto_cofinite
  change ∀ᶠ k in atTop, decide (n (φ k) ∈ A b) = decide (c ≤ b)
  by_cases hb : c ≤ b
  · filter_upwards [hinj.eventually (A_mono hb).eventually_cofinite_notMem] with k hk
    rw [decide_eq_true hb, decide_eq_true_eq]
    by_contra h
    exact hk ⟨hin k, h⟩
  · filter_upwards [hinj.eventually (hmin b (not_le.1 hb)).eventually_cofinite_notMem] with k hk
    rw [decide_eq_false hb, decide_eq_false_iff_not]
    exact fun h => hk ⟨mem_range_self _, h⟩

private theorem seq_K (x : ℕ → K) (hx : ∀ n, x n ≠ top) :
    ∃ y ≠ top, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 y) := by
  by_cases h : ∃ᶠ k in atTop, ∃ n, x k = nat n
  · obtain ⟨ψ, hψ, hn⟩ := extraction_of_frequently_atTop h
    choose n hn using hn
    obtain ⟨y, hy, φ, hφ, ht⟩ := seq_nat n
    refine ⟨y, hy, ψ ∘ φ, hψ.comp hφ, ht.congr fun k => (hn (φ k)).symm⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (not_frequently.1 h)
  have hg : ∀ k, ∃ g, x (N + k) = ord g := fun k => by
    rcases cases_K (x (N + k)) with h1 | h1 | h1
    · exact (hN _ (Nat.le_add_right _ _) h1).elim
    · exact h1
    · exact (hx _ h1).elim
  choose g hg using hg
  have hwf : (univ : Set I).IsPWO := (IsWF.of_wellFoundedLT _).isPWO
  obtain ⟨φ, hφ⟩ := hwf.exists_monotone_subseq (f := g) fun _ => mem_univ _
  obtain ⟨l, hl⟩ := exists_conv (g ∘ φ) hφ
  refine ⟨ord l, ord_ne_top l, fun k => N + φ k, fun a b hab => by
    exact Nat.add_lt_add_left (φ.strictMono hab) N, ?_⟩
  exact (tendsto_ord_conv hl).congr fun k => (hg (φ k)).symm

private theorem seq_pi {m : ℕ} (x : ℕ → Fin m → K) (hx : ∀ n i, x n i ≠ top) :
    ∃ y : Fin m → K, (∀ i, y i ≠ top) ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 y) := by
  have key : ∀ s : Finset (Fin m), ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ i ∈ s, ∃ y ≠ top, Tendsto (fun k => x (φ k) i) atTop (𝓝 y) := by
    intro s
    induction s using Finset.induction with
    | empty => exact ⟨id, strictMono_id, by simp⟩
    | insert j s _ ih =>
      obtain ⟨φ, hφ, h⟩ := ih
      obtain ⟨y, hy, ψ, hψ, ht⟩ := seq_K (fun k => x (φ k) j) fun k => hx _ _
      refine ⟨φ ∘ ψ, hφ.comp hψ, fun i hi => ?_⟩
      rcases Finset.mem_insert.1 hi with rfl | hi
      · exact ⟨y, hy, ht⟩
      · obtain ⟨z, hz, h'⟩ := h i hi
        exact ⟨z, hz, h'.comp hψ.tendsto_atTop⟩
  obtain ⟨φ, hφ, h⟩ := key Finset.univ
  choose y hy ht using fun i => h i (Finset.mem_univ i)
  exact ⟨y, hy, φ, hφ, tendsto_pi_nhds.2 ht⟩

/-! ### The key lemma about relatively closed sets of words -/

private theorem step {m : ℕ} (S : Set (Fin m → K)) (hSX : ∀ y ∈ S, ∀ i, y i ≠ top)
    (hS : ∀ y ∈ closure S, (∀ i, y i ≠ top) → y ∈ S) (a : Fin m → K) (ha : a ∈ closure S)
    (W : Fin m → Set K) (hW : ∀ i, IsClopen (W i)) (haW : ∀ i, a i ≠ top → a i ∈ W i)
    (b : I) :
    ∃ y ∈ S, (∀ i, a i ≠ top → y i ∈ W i) ∧ ∀ j, a j = top → ∃ g, b < g ∧ y j = ord g := by
  classical
  obtain ⟨c, hc, hr⟩ := exists_seq_of_forall_finset_exists
    (fun y : Fin m → K => y ∈ S ∧ (∀ i, a i ≠ top → y i ∈ W i) ∧
      ∀ j, a j = top → coord (.inr b) (y j) = false)
    (fun x y => ∀ j, a j = top → y j ≠ x j) (by
      intro s hs
      let O : Fin m → Set K := fun i => if a i = top then
        {k | coord (.inr b) k = false} ∩ (↑(s.image fun x => x i))ᶜ else W i
      have hO : IsOpen (univ.pi O) := by
        refine isOpen_set_pi finite_univ fun i _ => ?_
        by_cases hi : a i = top
        · simp only [O, ite_eq_left hi]
          exact (isClopen_coord _ _).isOpen.inter
            (s.image fun x => x i).finite_toSet.isClosed.isOpen_compl
        · simp only [O, ite_eq_right hi]
          exact (hW i).isOpen
      have haO : a ∈ univ.pi O := by
        intro i _
        by_cases hi : a i = top
        · simp only [O, ite_eq_left hi]
          refine ⟨by rw [mem_ofPred_eq, hi]; rfl, fun h => ?_⟩
          obtain ⟨x, hx, e⟩ := Finset.mem_image.1 h
          exact hSX x (hs x hx).1 i (e.trans hi)
        · simp only [O, ite_eq_right hi]
          exact haW i hi
      obtain ⟨y, hyO, hyS⟩ := mem_closure_iff.1 ha _ hO haO
      refine ⟨y, ⟨hyS, fun i hi => ?_, fun j hj => ?_⟩, fun x hx j hj e => ?_⟩
      · simpa only [O, ite_eq_right hi] using hyO i (mem_univ _)
      · have := hyO j (mem_univ _)
        simp only [O, ite_eq_left hj] at this
        exact this.1
      · have := hyO j (mem_univ _)
        simp only [O, ite_eq_left hj] at this
        exact this.2 (Finset.mem_image.2 ⟨x, hx, e.symm⟩))
  obtain ⟨y, hy, φ, hφ, ht⟩ := seq_pi c fun n => hSX _ (hc n).1
  have hyS : y ∈ S := hS y (mem_closure_of_tendsto ht (Eventually.of_forall fun n => (hc _).1)) hy
  have hti : ∀ i, Tendsto (fun n => c (φ n) i) atTop (𝓝 (y i)) := tendsto_pi_nhds.1 ht
  refine ⟨y, hyS, fun i hi => ?_, fun j hj => ?_⟩
  · exact (hW i).isClosed.mem_of_tendsto (hti i) (Eventually.of_forall fun n => (hc _).2.1 i hi)
  have hb : coord (.inr b) (y j) = false :=
    (isClopen_coord _ _).isClosed.mem_of_tendsto (hti j)
      (Eventually.of_forall fun n => (hc _).2.2 j hj)
  rcases cases_K (y j) with ⟨n, hn⟩ | ⟨g, hg⟩ | h
  · have : ∀ᶠ k in atTop, c (φ k) j = nat n := by
      have h1 : {k : K | coord (.inl n) k = true} ∈ 𝓝 (y j) :=
        (isClopen_coord _ _).isOpen.mem_nhds (by rw [hn]; exact decide_eq_true rfl)
      exact ((hti j).eventually_mem h1).mono fun k hk => eq_nat hk
    obtain ⟨N, hN⟩ := eventually_atTop.1 this
    exact (hr _ _ (hφ (Nat.lt_succ_self N)) j hj
      ((hN (N + 1) (Nat.le_succ N)).trans (hN N le_rfl).symm)).elim
  · refine ⟨g, ?_, hg⟩
    rw [hg] at hb
    change decide (g ≤ b) = false at hb
    exact not_le.1 (of_decide_eq_false hb)
  · exact (hy j h).elim

private theorem eq_of_coord {x k : K} (hx : x ≠ top) {d : I} (hd : ∀ g, x = ord g → g ≤ d)
    (h : ∀ t : ℕ ⊕ Iic d, coord (t.map id Subtype.val) k = coord (t.map id Subtype.val) x) :
    k = x := by
  rcases cases_K x with ⟨n, hn⟩ | ⟨g, hg⟩ | h'
  · rw [hn]
    refine eq_nat ?_
    have h1 : k.val.1 n = x.val.1 n := h (.inl n)
    rw [h1, hn]
    exact decide_eq_true rfl
  · have hgd := hd g hg
    have hu : ∀ n, k.val.1 n = false := fun n => by
      have h1 : k.val.1 n = x.val.1 n := h (.inl n)
      rw [h1, hg]
      rfl
    have hv : ∀ c ≤ d, k.val.2 c = decide (g ≤ c) := fun c hc => by
      have h1 : k.val.2 c = x.val.2 c := h (.inr ⟨c, hc⟩)
      rw [h1, hg]
      rfl
    have hkg : k.val.2 g = true := by
      rw [hv g hgd]
      exact decide_eq_true le_rfl
    rcases cases_K k with ⟨n, hn⟩ | ⟨g', hg'⟩ | hk
    · have := hu n
      rw [hn] at this
      exact absurd (decide_eq_false_iff_not.1 this) (not_not.2 rfl)
    · rw [hg'] at hkg
      change decide (g' ≤ g) = true at hkg
      have h1 : g' ≤ g := of_decide_eq_true hkg
      have h2 := hv g' (h1.trans hgd)
      rw [hg'] at h2
      change decide (g' ≤ g') = decide (g ≤ g') at h2
      rw [decide_eq_true le_rfl] at h2
      rw [hg', hg, le_antisymm h1 (of_decide_eq_true h2.symm)]
    · rw [hk] at hkg
      exact Bool.noConfusion hkg
  · exact (hx h').elim

open Classical in
private theorem key {m : ℕ} (S : Set (Fin m → K)) (hSX : ∀ y ∈ S, ∀ i, y i ≠ top)
    (hS : ∀ y ∈ closure S, (∀ i, y i ≠ top) → y ∈ S) (a : Fin m → K) (ha : a ∈ closure S)
    (b : I) : ∃ l, b < l ∧ (fun i => if a i = top then ord l else a i) ∈ S := by
  classical
  -- a level above all the limit points occurring in `a`
  have hlev : {g | ∃ i, a i = ord g}.Countable := by
    have : {g | ∃ i, a i = ord g} = ⋃ i, {g | a i = ord g} := by
      ext
      simp only [mem_ofPred_eq, mem_iUnion]
    rw [this]
    refine countable_iUnion fun i => Set.Subsingleton.countable fun g hg g' hg' => ?_
    have e : ord g = ord g' := (Eq.symm hg).trans hg'
    have h1 : decide (g ≤ g') = decide (g' ≤ g') := congrArg (coord (.inr g')) e
    have h2 : decide (g ≤ g) = decide (g' ≤ g) := congrArg (coord (.inr g)) e
    rw [decide_eq_true le_rfl] at h1 h2
    exact le_antisymm (of_decide_eq_true h1) (of_decide_eq_true h2.symm)
  obtain ⟨d, hd⟩ := exists_gt_of_countable _ hlev
  let T := ℕ ⊕ Iic d
  let cd : T → K → Bool := fun t k => coord (t.map id Subtype.val) k
  have htrue : ∀ i, ∃ t : T, a i ≠ top → cd t (a i) = true := by
    intro i
    rcases cases_K (a i) with ⟨n, hn⟩ | ⟨g, hg⟩ | h
    · exact ⟨.inl n, fun _ => by rw [hn]; exact decide_eq_true rfl⟩
    · refine ⟨.inr ⟨g, (hd g ⟨i, hg⟩).le⟩, fun _ => ?_⟩
      rw [hg]
      change decide (g ≤ g) = true
      exact decide_eq_true le_rfl
    · exact ⟨.inl 0, fun h' => (h' h).elim⟩
  choose t0 ht0 using htrue
  let F0 : Finset T := Finset.univ.image t0
  let W : Finset T → Fin m → Set K := fun F i =>
    if a i = top then ∅ else ⋂ t ∈ F ∪ F0, {k | cd t k = cd t (a i)}
  have hWc : ∀ F i, IsClopen (W F i) := fun F i => by
    by_cases hi : a i = top
    · simp only [W, ite_eq_left hi]
      exact isClopen_empty
    · simp only [W, ite_eq_right hi]
      exact isClopen_biInter_finset fun t _ => isClopen_coord _ _
  have haW : ∀ F i, a i ≠ top → a i ∈ W F i := fun F i hi => by
    simp only [W, ite_eq_right hi, mem_iInter]
    exact fun _ _ => rfl
  have hWt : ∀ F i, top ∉ W F i := fun F i h => by
    by_cases hi : a i = top
    · simp only [W, ite_eq_left hi] at h
      exact h
    · simp only [W, ite_eq_right hi, mem_iInter] at h
      have h1 : cd (t0 i) top = true :=
        (h (t0 i) (Finset.mem_union_right _ (Finset.mem_image_of_mem _
          (Finset.mem_univ i)))).trans (ht0 i hi)
      have h2 : cd (t0 i) top = false := by
        dsimp only [cd]
        rcases t0 i with n | c <;> rfl
      rw [h2] at h1
      exact Bool.noConfusion h1
  have hstep := fun (F : Finset T) (b' : I) =>
    step S hSX hS a ha (W F) (hWc F) (haW F) b'
  choose y hyS hyW hyJ using hstep
  have hg : ∀ F b' j, ∃ g : I, a j = top → b' < g ∧ y F b' j = ord g := fun F b' j => by
    by_cases hj : a j = top
    · obtain ⟨g, hg⟩ := hyJ F b' j hj
      exact ⟨g, fun _ => hg⟩
    · exact ⟨b', fun h => (hj h).elim⟩
  choose γ hγ using hg
  have hT : #T < #I := by
    have h1 : #(Iic d) < #I := by
      obtain ⟨e, he⟩ := exists_above d
      exact (mk_le_mk_of_subset (Iic_subset_Iio.2 he)).trans_lt (hI.mk_Iio_lt e)
    change #(ℕ ⊕ Iic d) < #I
    rw [mk_sum, lift_id, lift_id, mk_nat]
    exact add_lt_of_lt hI.aleph0_lt.le hI.aleph0_lt h1
  have hFT : #(Finset T × Fin m) < #I := by
    have : Infinite T := inferInstanceAs (Infinite (ℕ ⊕ Iic d))
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact mul_lt_of_lt hI.aleph0_lt.le hT ((lt_aleph0_of_finite _).trans hI.aleph0_lt)
  have hbound : ∀ b', ∃ c, b' < c ∧ ∀ F j, γ F b' j < c := fun b' => by
    have h1 : #(insert b' (range fun p : Finset T × Fin m => γ p.1 b' p.2) : Set I) < #I := by
      refine mk_insert_le.trans_lt (add_lt_of_lt hI.aleph0_lt.le (mk_range_le.trans_lt hFT) ?_)
      exact one_lt_aleph0.trans hI.aleph0_lt
    obtain ⟨c, hc⟩ := hI.exists_gt _ h1
    exact ⟨c, hc _ (mem_insert _ _), fun F j =>
      hc _ (mem_insert_of_mem _ ⟨(F, j), rfl⟩)⟩
  choose g hgb hgγ using hbound
  let β : ℕ → I := fun n => g^[n] b
  have hβ : ∀ n, β (n + 1) = g (β n) := fun n => iterate_succ_apply' g n b
  have hβm : Monotone β := monotone_nat_of_le_succ fun n => hβ n ▸ (hgb (β n)).le
  obtain ⟨l, hl⟩ := exists_conv β hβm
  have hbl : b < l := (hβ 0 ▸ hgb b : b < β 1).trans_le (hl.le 1)
  refine ⟨l, hbl, ?_⟩
  let Z : Finset T → Set (Fin m → K) := fun F =>
    closure S ∩ {z | (∀ i, a i ≠ top → z i ∈ W F i) ∧ ∀ i, a i = top → z i = ord l}
  have hZc : ∀ F, IsClosed (Z F) := fun F => by
    refine isClosed_closure.inter ?_
    simp only [ofPred_and, ofPred_forall]
    refine IsClosed.inter ?_ ?_
    · exact isClosed_iInter fun i => isClosed_iInter fun _ =>
        (hWc F i).isClosed.preimage (continuous_apply i)
    · exact isClosed_iInter fun i => isClosed_iInter fun _ =>
        isClosed_eq (continuous_apply i) continuous_const
  have hZne : ∀ F, (Z F).Nonempty := fun F => by
    let U : Ultrafilter ℕ := Ultrafilter.of atTop
    have hU : (U : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
    obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (U.map fun n => y F (β n))
      (le_principal_iff.2 univ_mem)
    have ht : Tendsto (fun n => y F (β n)) U (𝓝 z) := hz
    refine ⟨z, mem_closure_of_tendsto ht (Eventually.of_forall fun n => hyS _ _), ?_, ?_⟩
    · intro i hi
      exact (hWc F i).isClosed.mem_of_tendsto ((continuous_apply i).tendsto z |>.comp ht)
        (Eventually.of_forall fun n => hyW _ _ i hi)
    · intro j hj
      have hγ1 : ∀ n, β n < γ F (β n) j := fun n => (hγ _ _ _ hj).1
      have hγ2 : ∀ n, γ F (β n) j < β (n + 1) := fun n => hβ n ▸ hgγ (β n) F j
      have hcv : Conv (fun n => γ F (β n) j) l := by
        refine ⟨monotone_nat_of_le_succ fun n => ((hγ2 n).trans (hγ1 (n + 1))).le,
          fun c => ⟨fun h n => ?_, fun h => ?_⟩⟩
        · exact (hγ2 n).le.trans ((hl.le _).trans h)
        · exact (hl.2 c).2 fun n => (hγ1 n).le.trans (h n)
      refine tendsto_nhds_unique ((continuous_apply j).tendsto z |>.comp ht) ?_
      exact ((tendsto_ord_conv hcv).mono_left hU).congr fun n => ((hγ _ _ _ hj).2).symm
  have hdir : Directed (· ⊇ ·) Z := by
    intro F G
    have hmono : ∀ F F' : Finset T, F ⊆ F' → Z F' ⊆ Z F := by
      intro F F' h z hz
      refine ⟨hz.1, fun i hi => ?_, hz.2.2⟩
      have := hz.2.1 i hi
      simp only [W, ite_eq_right hi] at this ⊢
      exact biInter_subset_biInter_left (Finset.union_subset_union_left h) this
    exact ⟨F ∪ G, hmono _ _ Finset.subset_union_left, hmono _ _ Finset.subset_union_right⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed Z hdir hZne
    (fun F => (hZc F).isCompact) hZc
  rw [mem_iInter] at hz
  have he : (fun i => if a i = top then ord l else a i) = z := by
    funext i
    by_cases hi : a i = top
    · rw [ite_eq_left hi, (hz ∅).2.2 i hi]
    rw [ite_eq_right hi]
    refine (eq_of_coord hi (d := d) (fun g hg => (hd g ⟨i, hg⟩).le) fun t => ?_).symm
    have := (hz {t}).2.1 i hi
    simp only [W, ite_eq_right hi, mem_iInter] at this
    exact this t (Finset.mem_union_left _ (Finset.mem_singleton_self t))
  rw [he]
  refine hS z (hz ∅).1 fun i => ?_
  by_cases hi : a i = top
  · rw [(hz ∅).2.2 i hi]
    exact ord_ne_top l
  · intro h
    exact hWt ∅ i (h ▸ (hz ∅).2.1 i hi)

/-! ### The free Boolean group on `K` with the topology final for the words -/

private def L : Type := FreeBoolean K

private instance : CommGroup L := inferInstanceAs (CommGroup (FreeBoolean K))

private def word (m : ℕ) (a : Fin m → K) : L := FreeBoolean.word m a

private def supp (z : L) : Finset K := FreeBoolean.support (show FreeBoolean K from z)

private def letter (k : K) : L := FreeBoolean.ι k

private def par (V : Set K) : L →* Multiplicative (ZMod 2) := FreeBoolean.parIn V

private def len (n : ℕ) : Set L := {z | (supp z).card ≤ n}

private noncomputable instance : TopologicalSpace L :=
  ⨆ m, TopologicalSpace.coinduced (word m) inferInstance

private theorem isOpen_L {U : Set L} : IsOpen U ↔ ∀ m, IsOpen (word m ⁻¹' U) := by
  change IsOpen[⨆ m, TopologicalSpace.coinduced (word m) inferInstance] U ↔ _
  rw [isOpen_iSup_iff]
  rfl

private theorem isClosed_L {D : Set L} : IsClosed D ↔ ∀ m, IsClosed (word m ⁻¹' D) := by
  simp only [← isOpen_compl_iff, isOpen_L, preimage_compl]

private theorem continuous_word (m : ℕ) : Continuous (word m) :=
  continuous_def.2 fun _ hU => isOpen_L.1 hU m

private theorem continuous_letter : Continuous letter := by
  have : letter = fun k => word 1 fun _ => k := by
    funext k
    exact (Fin.prod_univ_one fun _ : Fin 1 => letter k).symm
  rw [this]
  exact (continuous_word 1).comp (continuous_pi fun _ => continuous_id)

private theorem mul_self_L (z : L) : z * z = 1 := by
  have h : ∀ x : FreeBoolean K, x * x = 1 := fun x => by
    refine FreeBoolean.toFinsupp_injective ?_
    change x.toAdd + x.toAdd = (0 : K →₀ ZMod 2)
    ext y
    exact CharTwo.add_self_eq_zero _
  exact h z

private theorem letter_sq (k : K) : letter k * letter k = 1 := mul_self_L _

private theorem prod_letter (z : L) : ∏ x ∈ supp z, letter x = z :=
  FreeBoolean.ofFinset_support (show FreeBoolean K from z)

private theorem par_letter_of_mem {V : Set K} {k : K} (h : k ∈ V) :
    par V (letter k) = Multiplicative.ofAdd 1 := FreeBoolean.parIn_ι_of_mem h

private theorem par_letter_of_notMem {V : Set K} {k : K} (h : k ∉ V) : par V (letter k) = 1 :=
  FreeBoolean.parIn_ι_of_notMem h

private theorem ofAdd_ne : Multiplicative.ofAdd (1 : ZMod 2) ≠ 1 := by decide

private theorem par_ne {V : Set K} {z : L} {p : K} (hp : p ∈ supp z) (hpV : p ∈ V)
    (h : ∀ q ∈ supp z, q ∈ V → q = p) : par V z ≠ 1 := by
  have : par V z = par V (letter p) := by
    conv_lhs => rw [← prod_letter z]
    rw [map_prod]
    exact Finset.prod_eq_single_of_mem p hp fun q hq hne =>
      par_letter_of_notMem fun hqV => hne (h q hq hqV)
  rw [this, par_letter_of_mem hpV]
  exact ofAdd_ne

private theorem par_eq_one {V : Set K} {z : L} (h : ∀ q ∈ supp z, q ∉ V) : par V z = 1 := by
  conv_lhs => rw [← prod_letter z]
  rw [map_prod]
  exact Finset.prod_eq_one fun q hq => par_letter_of_notMem (h q hq)

private theorem par_top_iff (z : L) : par {top} z = 1 ↔ top ∉ supp z := by
  refine ⟨fun h hz => par_ne hz rfl (fun q _ hq => hq) h, fun h => par_eq_one fun q hq e => ?_⟩
  exact h ((show q = top from e) ▸ hq)

private theorem continuous_par {V : Set K} (hV : IsClopen V) : Continuous (par V) := by
  classical
  refine continuous_iSup_dom.2 fun m => continuous_coinduced_dom.2 ?_
  have h1 : Continuous fun k => par V (letter k) := by
    have : (fun k => par V (letter k)) =
        fun k => if k ∈ V then Multiplicative.ofAdd 1 else 1 := by
      funext k
      split_ifs with h
      · exact par_letter_of_mem h
      · exact par_letter_of_notMem h
    rw [this]
    refine continuous_if (fun k hk => ?_) continuousOn_const continuousOn_const
    change k ∈ frontier V at hk
    rw [hV.frontier_eq] at hk
    exact hk.elim
  have : (par V) ∘ word m = fun a => ∏ i, par V (letter (a i)) := by
    funext a
    exact map_prod (par V) (fun i => letter (a i)) Finset.univ
  rw [this]
  exact continuous_finsetProd _ fun i _ => h1.comp (continuous_apply i)

private instance : T2Space L := by
  refine ⟨fun x y hxy => ?_⟩
  have hg : x * y ≠ 1 := fun h => hxy <| by
    calc x = x * (y * y) := by rw [mul_self_L, mul_one]
      _ = y := by rw [← mul_assoc, h, one_mul]
  have hne : (supp (x * y)).Nonempty := by
    rw [← Finset.ne_empty_iff_nonempty]
    intro h
    exact hg (by rw [← prod_letter (x * y), h, Finset.prod_empty])
  obtain ⟨p, hp⟩ := hne
  have hsep : ∀ q : K, ∃ V : Set K, IsClopen V ∧ p ∈ V ∧ (q ≠ p → q ∉ V) := fun q => by
    by_cases h : q = p
    · exact ⟨univ, isClopen_univ, mem_univ _, fun h' => (h' h).elim⟩
    have : ∃ t, coord t q ≠ coord t p := by
      by_contra! hn
      exact h (Subtype.ext (Prod.ext (funext fun n => hn (.inl n))
        (funext fun a => hn (.inr a))))
    obtain ⟨t, ht⟩ := this
    exact ⟨{k | coord t k = coord t p}, isClopen_coord _ _, rfl, fun _ => ht⟩
  choose V hVc hpV hqV using hsep
  have hV : IsClopen (⋂ q ∈ supp (x * y), V q) := isClopen_biInter_finset fun q _ => hVc q
  have hpar : par (⋂ q ∈ supp (x * y), V q) (x * y) ≠ 1 := by
    refine par_ne hp (mem_iInter₂.2 fun q _ => hpV q) fun q hq hqm => ?_
    by_contra h
    exact hqV q h (mem_iInter₂.1 hqm q hq)
  have hxy' : par (⋂ q ∈ supp (x * y), V q) x ≠ par (⋂ q ∈ supp (x * y), V q) y := fun h => by
    refine hpar ?_
    rw [map_mul, h, ← map_mul, mul_self_L, map_one]
  obtain ⟨U, W, hU, hW, hxU, hyW, hd⟩ := t2_separation hxy'
  exact ⟨_, _, hU.preimage (continuous_par hV), hW.preimage (continuous_par hV), hxU, hyW,
    hd.preimage _⟩

private theorem supp_word_le (m : ℕ) (a : Fin m → K) : word m a ∈ len m :=
  FreeBoolean.card_support_word_le m a

private theorem exists_word (z : L) : ∃ a : Fin (supp z).card → K,
    word _ a = z ∧ ∀ i, a i ∈ supp z := by
  classical
  refine ⟨fun i => ((supp z).equivFin.symm i : K), ?_, fun i => ((supp z).equivFin.symm i).property⟩
  conv_rhs => rw [← prod_letter z]
  rw [← Finset.prod_coe_sort (supp z) letter]
  exact Fintype.prod_equiv (supp z).equivFin.symm _ (fun x => letter x) fun _ => rfl

private theorem len_mono {m n : ℕ} (h : m ≤ n) : len m ⊆ len n := fun _ hz => le_trans hz h

private theorem len_eq (n : ℕ) : len n = ⋃ m ∈ Iic n, range (word m) := by
  ext z
  simp only [mem_iUnion, exists_prop, mem_Iic, mem_range]
  constructor
  · intro hz
    obtain ⟨a, ha, -⟩ := exists_word z
    exact ⟨_, hz, a, ha⟩
  · rintro ⟨m, hm, a, rfl⟩
    exact len_mono hm (supp_word_le m a)

private theorem isCompact_len (n : ℕ) : IsCompact (len n) := by
  rw [len_eq]
  exact (finite_Iic n).isCompact_biUnion fun m _ => isCompact_range (continuous_word m)

private theorem isClosed_of_len {D : Set L} (h : ∀ n, IsClosed (D ∩ len n)) : IsClosed D := by
  refine isClosed_L.2 fun m => ?_
  have : word m ⁻¹' D = word m ⁻¹' (D ∩ len m) := by
    ext a
    exact ⟨fun ha => ⟨ha, supp_word_le m a⟩, fun ha => ha.1⟩
  rw [this]
  exact (h m).preimage (continuous_word m)

private theorem isCompact_bad {U : Set L} (hU : IsOpen U) (n : ℕ) :
    IsCompact {p : L × L | p.1 ∈ len n ∧ p.2 ∈ len n ∧ p.1 * p.2 ∉ U} := by
  have : {p : L × L | p.1 ∈ len n ∧ p.2 ∈ len n ∧ p.1 * p.2 ∉ U} =
      ⋃ k ∈ Iic n, ⋃ l ∈ Iic n, (fun q : (Fin k → K) × (Fin l → K) => (word k q.1, word l q.2)) ''
        {q | word (k + l) (Fin.append q.1 q.2) ∉ U} := by
    have happ : ∀ (k l : ℕ) (a : Fin k → K) (b : Fin l → K),
        word (k + l) (Fin.append a b) = word k a * word l b := fun k l a b => by
      change ∏ i, letter (Fin.append a b i) = (∏ i, letter (a i)) * ∏ i, letter (b i)
      rw [Fin.prod_univ_add]
      simp only [Fin.append_left, Fin.append_right]
    ext ⟨x, y⟩
    simp only [len_eq, mem_ofPred_eq, mem_iUnion, mem_image, mem_range, exists_prop, Prod.mk.injEq,
      Prod.exists]
    constructor
    · rintro ⟨⟨k, hk, a, rfl⟩, ⟨l, hl, b, rfl⟩, h⟩
      exact ⟨k, hk, l, hl, a, b, by rwa [happ], rfl, rfl⟩
    · rintro ⟨k, hk, l, hl, a, b, h, rfl, rfl⟩
      rw [happ] at h
      exact ⟨⟨k, hk, a, rfl⟩, ⟨l, hl, b, rfl⟩, h⟩
  rw [this]
  refine (finite_Iic n).isCompact_biUnion fun k _ => (finite_Iic n).isCompact_biUnion fun l _ => ?_
  refine IsCompact.image ?_ (((continuous_word k).comp continuous_fst).prodMk
    ((continuous_word l).comp continuous_snd))
  refine IsClosed.isCompact (hU.isClosed_compl.preimage ((continuous_word (k + l)).comp ?_))
  refine continuous_pi fun i => ?_
  induction i using Fin.addCases with
  | left i =>
    simp only [Fin.append_left]
    exact (continuous_apply i).comp continuous_fst
  | right i =>
    simp only [Fin.append_right]
    exact (continuous_apply i).comp continuous_snd

/-- One step of the construction of product neighbourhoods. -/
private theorem thicken {U : Set L} (hU : IsOpen U) (n : ℕ) {A B : Set L} (hA : IsCompact A)
    (hB : IsCompact B) (hAn : A ⊆ len n) (hBn : B ⊆ len n)
    (h : ∀ a ∈ A, ∀ b ∈ B, a * b ∈ U) :
    ∃ A' B' : Set L, IsCompact A' ∧ IsCompact B' ∧ A' ⊆ len n ∧ B' ⊆ len n ∧
      (∀ a ∈ A', ∀ b ∈ B', a * b ∈ U) ∧
      (∃ O, IsOpen O ∧ A ⊆ O ∧ O ∩ len n ⊆ A') ∧ (∃ O, IsOpen O ∧ B ⊆ O ∧ O ∩ len n ⊆ B') := by
  have hsub : A ×ˢ B ⊆ {p : L × L | p.1 ∈ len n ∧ p.2 ∈ len n ∧ p.1 * p.2 ∉ U}ᶜ :=
    fun p hp hbad => hbad.2.2 (h _ hp.1 _ hp.2)
  obtain ⟨u, v, hu, hv, hAu, hBv, huv⟩ :=
    generalized_tube_lemma hA hB (isCompact_bad hU n).isClosed.isOpen_compl hsub
  have shrink : ∀ C w : Set L, IsCompact C → C ⊆ len n → IsOpen w → C ⊆ w →
      ∃ C', IsCompact C' ∧ C' ⊆ len n ∧ C' ⊆ w ∧ ∃ O, IsOpen O ∧ C ⊆ O ∧ O ∩ len n ⊆ C' := by
    intro C w hC hCn hw hCw
    obtain ⟨O, O', hO, hO', hCO, hwO', hd⟩ := SeparatedNhds.of_isCompact_isCompact hC
      ((isCompact_len n).diff hw) (disjoint_sdiff_right.mono_left hCw)
    refine ⟨closure O ∩ len n, (isCompact_len n).inter_left isClosed_closure,
      inter_subset_right, fun z hz => ?_, O, hO, hCO, inter_subset_inter_left _ subset_closure⟩
    by_contra hzw
    exact Set.disjoint_left.1 (hd.closure_left hO') hz.1 (hwO' ⟨hz.2, hzw⟩)
  obtain ⟨A', hA', hAn', hAw, hAO⟩ := shrink A u hA hAn hu hAu
  obtain ⟨B', hB', hBn', hBw, hBO⟩ := shrink B v hB hBn hv hBv
  refine ⟨A', B', hA', hB', hAn', hBn', fun a ha b hb => ?_, hAO, hBO⟩
  by_contra hab
  exact huv (mk_mem_prod (hAw ha) (hBw hb)) ⟨hAn' ha, hBn' hb, hab⟩

private instance : ContinuousMul L := by
  refine ⟨continuous_def.2 fun U hU => isOpen_prod_iff.2 fun x y hxy => ?_⟩
  let N := max (supp x).card (supp y).card
  let Good (k : ℕ) (p : Set L × Set L) : Prop :=
    IsCompact p.1 ∧ IsCompact p.2 ∧ p.1 ⊆ len (N + k) ∧ p.2 ⊆ len (N + k) ∧
      ∀ a ∈ p.1, ∀ b ∈ p.2, a * b ∈ U
  let Next (k : ℕ) (p q : Set L × Set L) : Prop :=
    (∃ O, IsOpen O ∧ p.1 ⊆ O ∧ O ∩ len (N + (k + 1)) ⊆ q.1) ∧
      ∃ O, IsOpen O ∧ p.2 ⊆ O ∧ O ∩ len (N + (k + 1)) ⊆ q.2
  have hstep : ∀ k p, Good k p → ∃ q, Good (k + 1) q ∧ Next k p q := by
    intro k p hp
    have hle : len (N + k) ⊆ len (N + (k + 1)) := len_mono (by omega)
    obtain ⟨A', B', h1, h2, h3, h4, h5, h6, h7⟩ := thicken hU (N + (k + 1)) hp.1 hp.2.1
      (hp.2.2.1.trans hle) (hp.2.2.2.1.trans hle) hp.2.2.2.2
    exact ⟨(A', B'), ⟨h1, h2, h3, h4, h5⟩, h6, h7⟩
  have h0 : Good 0 ({x}, {y}) := by
    refine ⟨isCompact_singleton, isCompact_singleton, ?_, ?_, ?_⟩
    · intro z hz
      rw [mem_singleton_iff.1 hz]
      exact le_max_left (α := ℕ) _ _
    · intro z hz
      rw [mem_singleton_iff.1 hz]
      exact le_max_right (α := ℕ) _ _
    · rintro a rfl b rfl
      exact hxy
  choose nx hnx hnx' using hstep
  let seq : (k : ℕ) → {p // Good k p} :=
    fun k => Nat.rec ⟨_, h0⟩ (fun k p => ⟨nx k p.val p.property, hnx k p.val p.property⟩) k
  have hseq : ∀ k, Next k (seq k).val (seq (k + 1)).val :=
    fun k => hnx' k (seq k).val (seq k).property
  have build : ∀ A : ℕ → Set L, (∀ k, A k ⊆ len (N + k)) →
      (∀ k, ∃ O, IsOpen O ∧ A k ⊆ O ∧ O ∩ len (N + (k + 1)) ⊆ A (k + 1)) →
      Monotone A ∧ IsOpen (⋃ k, A k) := by
    intro A hA hO
    have hmono : Monotone A := monotone_nat_of_le_succ fun k z hz => by
      obtain ⟨O, -, h1, h2⟩ := hO k
      exact h2 ⟨h1 hz, len_mono (by omega) (hA k hz)⟩
    refine ⟨hmono, isOpen_L.2 fun m => isOpen_iff_forall_mem_open.2 fun w hw => ?_⟩
    obtain ⟨k, hk⟩ := mem_iUnion.1 hw
    obtain ⟨O, hOo, h1, h2⟩ := hO (max k m)
    refine ⟨word m ⁻¹' O, fun w' hw' => ?_, hOo.preimage (continuous_word m),
      h1 (hmono (le_max_left k m) hk)⟩
    exact mem_iUnion.2 ⟨_, h2 ⟨hw', len_mono (by omega) (supp_word_le m w')⟩⟩
  obtain ⟨hm1, ho1⟩ := build (fun k => (seq k).val.1) (fun k => (seq k).property.2.2.1)
    fun k => (hseq k).1
  obtain ⟨hm2, ho2⟩ := build (fun k => (seq k).val.2) (fun k => (seq k).property.2.2.2.1)
    fun k => (hseq k).2
  refine ⟨_, _, ho1, ho2, mem_iUnion.2 ⟨0, rfl⟩, mem_iUnion.2 ⟨0, rfl⟩, ?_⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 ha
  obtain ⟨j, hj⟩ := mem_iUnion.1 hb
  exact (seq (max i j)).property.2.2.2.2 a (hm1 (le_max_left i j) hi) b (hm2 (le_max_right i j) hj)

private instance : IsTopologicalGroup L where
  continuous_inv := by
    have : (Inv.inv : L → L) = id := funext fun z => inv_eq_of_mul_eq_one_right (mul_self_L z)
    rw [this]
    exact continuous_id

private instance : SigmaCompactSpace L := by
  refine ⟨⟨len, isCompact_len, eq_univ_of_forall fun z => ?_⟩⟩
  exact mem_iUnion.2 ⟨(supp z).card, show (supp z).card ≤ _ from le_rfl⟩

/-! ### The subgroup of words avoiding the point at infinity -/

private def G : Subgroup L := (par {top}).ker

private theorem mem_G {z : L} : z ∈ G ↔ top ∉ supp z := par_top_iff z

private theorem word_mem_G {m : ℕ} {a : Fin m → K} (h : ∀ i, a i ≠ top) : word m a ∈ G := by
  change par {top} (∏ i, letter (a i)) = 1
  rw [map_prod]
  exact Finset.prod_eq_one fun i _ => par_letter_of_notMem (h i)

private theorem exists_word_G {z : L} (hz : z ∈ G) :
    ∃ a : Fin (supp z).card → K, word _ a = z ∧ ∀ i, a i ≠ top := by
  obtain ⟨a, ha, hs⟩ := exists_word z
  exact ⟨a, ha, fun i e => mem_G.1 hz (e ▸ hs i)⟩

/-- `z` with the letter at infinity replaced by the limit point `l`. -/
private def repl (z : L) (l : I) : L := z * letter top * letter (ord l)

private theorem repl_mem_G {z : L} (hz : z ∉ G) (l : I) : repl z l ∈ G := by
  have h2 : ∀ x : Multiplicative (ZMod 2), x ≠ 1 → x = Multiplicative.ofAdd 1 := by decide
  change par {top} (z * letter top * letter (ord l)) = 1
  rw [map_mul, map_mul, h2 _ hz, par_letter_of_mem rfl,
    par_letter_of_notMem (show ord l ∉ ({top} : Set K) from ord_ne_top l), mul_one]
  decide

private theorem repl_mem_len {z : L} (hz : z ∉ G) {n : ℕ} (hn : z ∈ len n) (l : I) :
    repl z l ∈ len n := by
  classical
  have htop : top ∈ supp z := not_not.1 fun h => hz (mem_G.2 h)
  have h0 : top ∉ supp (z * letter top) := by
    refine (par_top_iff _).1 ?_
    have h2 : ∀ x : Multiplicative (ZMod 2), x ≠ 1 → x * Multiplicative.ofAdd 1 = 1 := by decide
    rw [map_mul, par_letter_of_mem rfl]
    exact h2 _ hz
  have h1 : supp (z * letter top) ⊆ (supp z).erase top := fun q hq => by
    have := FreeBoolean.support_mul_ι_subset (show FreeBoolean K from z) top hq
    exact Finset.mem_erase.2 ⟨fun e => h0 (e ▸ hq),
      (Finset.mem_insert.1 this).resolve_left fun e => h0 (e ▸ hq)⟩
  have h3 : (supp (repl z l)).card ≤ (supp (z * letter top)).card + 1 :=
    (Finset.card_le_card (FreeBoolean.support_mul_ι_subset
      (show FreeBoolean K from z * letter top) (ord l))).trans (Finset.card_insert_le _ _)
  have h4 := Finset.card_le_card h1
  rw [Finset.card_erase_of_mem htop] at h4
  have h5 := Finset.card_pos.2 ⟨_, htop⟩
  change (supp (repl z l)).card ≤ n
  change (supp z).card ≤ n at hn
  omega

private theorem tendsto_repl (z : L) : Tendsto (repl z) atTop (𝓝 z) := by
  have h : Tendsto (repl z) atTop (𝓝 (z * letter top * letter top)) :=
    ((continuous_const_mul (z * letter top)).comp continuous_letter).tendsto top
      |>.comp tendsto_ord_top
  rwa [mul_assoc, letter_sq, mul_one] at h

private theorem tendsto_repl_conv (z : L) {f : ℕ → I} {l : I} (h : Conv f l) :
    Tendsto (fun n => repl z (f n)) atTop (𝓝 (repl z l)) :=
  ((continuous_const_mul (z * letter top)).comp continuous_letter).tendsto (ord l)
    |>.comp (tendsto_ord_conv h)

open Classical in
private theorem word_replace {m : ℕ} (a : Fin m → K) (h : word m a ∉ G) (l : I) :
    word m (fun i => if a i = top then ord l else a i) = repl (word m a) l := by
  classical
  let J := Finset.univ.filter fun i => a i = top
  let w : L := ∏ i ∈ Finset.univ.filter (fun i => ¬ a i = top), letter (a i)
  have h1 : word m a = letter top ^ J.card * w := by
    change ∏ i, letter (a i) = _
    rw [← Finset.prod_filter_mul_prod_filter_not Finset.univ fun i => a i = top,
      ← Finset.prod_const]
    congr 1
    exact Finset.prod_congr rfl fun i hi => by rw [(Finset.mem_filter.1 hi).2]
  have h2 : word m (fun i => if a i = top then ord l else a i) = letter (ord l) ^ J.card * w := by
    change ∏ i, letter (if a i = top then ord l else a i) = _
    rw [← Finset.prod_filter_mul_prod_filter_not Finset.univ fun i => a i = top,
      ← Finset.prod_const]
    congr 1
    · exact Finset.prod_congr rfl fun i hi => by rw [ite_eq_left (Finset.mem_filter.1 hi).2]
    · exact Finset.prod_congr rfl fun i hi => by rw [ite_eq_right (Finset.mem_filter.1 hi).2]
  have hw : par {top} w = 1 := by
    rw [map_prod]
    exact Finset.prod_eq_one fun i hi => par_letter_of_notMem (Finset.mem_filter.1 hi).2
  have hsq : ∀ k : K, letter k ^ 2 = 1 := fun k => by rw [pow_two, letter_sq]
  have hodd : Odd J.card := by
    rw [← Nat.not_even_iff_odd]
    rintro ⟨r, hr⟩
    refine h ?_
    change par {top} (word m a) = 1
    rw [h1, hr, ← two_mul, pow_mul, hsq, one_pow, one_mul, hw]
  obtain ⟨r, hr⟩ := hodd
  have hpow : ∀ k : K, letter k ^ J.card = letter k := fun k => by
    rw [hr, pow_succ, pow_mul, hsq, one_pow, one_mul]
  rw [h2, repl, h1, hpow, hpow, mul_comm (letter top) w, mul_assoc w, letter_sq, mul_one,
    mul_comm]

/-- The key fact: closure points outside `G` of a relatively closed subset of `G` are reached by
replacing the letter at infinity. -/
private theorem repl_mem {E : Set L} (hEG : E ⊆ G) (hE : ∀ z ∈ closure E, z ∈ G → z ∈ E)
    {z : L} (hz : z ∈ closure E) (hzG : z ∉ G) (b : I) : ∃ l, b < l ∧ repl z l ∈ E := by
  let S : (m : ℕ) → Set (Fin m → K) := fun m => {a | (∀ i, a i ≠ top) ∧ word m a ∈ E}
  have hScl : ∀ m, ∀ a ∈ closure (S m), word m a ∈ closure E := fun m a ha =>
    map_mem_closure (continuous_word m) ha fun _ h => h.2
  have hkey : ∀ m, ∀ a ∈ closure (S m), word m a ∉ G → ∀ b, ∃ l, b < l ∧ repl (word m a) l ∈ E := by
    intro m a ha hG b
    obtain ⟨l, hl, h⟩ := key (S m) (fun y hy => hy.1)
      (fun y hy h => ⟨h, hE _ (hScl m y hy) (word_mem_G h)⟩) a ha b
    exact ⟨l, hl, word_replace a hG l ▸ h.2⟩
  let D : Set L := ⋃ m, word m '' closure (S m)
  have hED : E ⊆ D := fun x hx => by
    obtain ⟨a, ha, ht⟩ := exists_word_G (hEG hx)
    exact mem_iUnion.2 ⟨_, a, subset_closure ⟨ht, ha.symm ▸ hx⟩, ha⟩
  have hD : IsClosed D := by
    refine isClosed_of_len fun n => ?_
    let R : Set L := ⋃ m ∈ Iic n, word m '' closure (S m)
    have hR : IsClosed R := ((finite_Iic n).isCompact_biUnion fun m _ =>
      isClosed_closure.isCompact.image (continuous_word m)).isClosed
    have hER : ∀ x ∈ E, x ∈ len n → x ∈ R := fun x hx hn => by
      obtain ⟨a, ha, ht⟩ := exists_word_G (hEG hx)
      exact mem_biUnion (mem_Iic.2 hn) ⟨a, subset_closure ⟨ht, ha.symm ▸ hx⟩, ha⟩
    have : D ∩ len n = R := by
      refine Subset.antisymm ?_ ?_
      · rintro x ⟨hx, hn⟩
        obtain ⟨m, a, ha, rfl⟩ := mem_iUnion.1 hx
        by_cases hG : word m a ∈ G
        · exact hER _ (hE _ (hScl m a ha) hG) hn
        · have : ∃ᶠ l in atTop, repl (word m a) l ∈ R := by
            refine frequently_atTop.2 fun b => ?_
            obtain ⟨l, hl, h⟩ := hkey m a ha hG b
            exact ⟨l, hl.le, hER _ h (repl_mem_len hG hn l)⟩
          exact hR.mem_of_frequently_of_tendsto this (tendsto_repl _)
      · refine iUnion₂_subset fun m hm => ?_
        rintro _ ⟨a, ha, rfl⟩
        exact ⟨mem_iUnion.2 ⟨m, a, ha, rfl⟩, len_mono hm (supp_word_le m a)⟩
    rw [this]
    exact hR
  obtain ⟨m, a, ha, rfl⟩ := mem_iUnion.1 (closure_minimal hED hD hz)
  exact hkey m a ha hzG b

/-! ### The properties of `G` -/

private theorem relClosed {E : Set G} (hE : IsClosed E) :
    ∀ z ∈ closure ((↑) '' E : Set L), z ∈ G → z ∈ ((↑) '' E : Set L) := by
  intro z hz hzG
  refine ⟨⟨z, hzG⟩, ?_, rfl⟩
  rw [← hE.closure_eq, closure_subtype]
  exact hz

private theorem sub_G (E : Set G) : ((↑) '' E : Set L) ⊆ G := by
  rintro _ ⟨x, -, rfl⟩
  exact x.property

private theorem normal_G : NormalSpace G := by
  refine ⟨fun E F hE hF hd => ?_⟩
  have hcl : Disjoint (closure ((↑) '' E : Set L)) (closure ((↑) '' F : Set L)) := by
    refine Set.disjoint_left.2 fun z hzE hzF => ?_
    by_cases hz : z ∈ G
    · obtain ⟨x, hx, e⟩ := relClosed hE z hzE hz
      obtain ⟨y, hy, e'⟩ := relClosed hF z hzF hz
      obtain rfl : x = y := Subtype.ext (e.trans e'.symm)
      exact Set.disjoint_left.1 hd hx hy
    choose p hp hpE using repl_mem (sub_G E) (relClosed hE) hzE hz
    choose q hq hqF using repl_mem (sub_G F) (relClosed hF) hzF hz
    obtain ⟨l, -, β, h1, h2⟩ := interleave p q hp hq (Classical.arbitrary I)
    have hG := repl_mem_G hz l
    have mem : ∀ C : Set G, IsClosed C → ∀ f : ℕ → I, Conv f l →
        (∀ n, repl z (f n) ∈ ((↑) '' C : Set L)) → (⟨repl z l, hG⟩ : G) ∈ C := by
      intro C hC f hf h
      obtain ⟨x, hx, e⟩ := relClosed hC _ (mem_closure_of_tendsto (tendsto_repl_conv z hf)
        (Eventually.of_forall h)) hG
      obtain rfl : x = ⟨repl z l, hG⟩ := Subtype.ext e
      exact hx
    exact Set.disjoint_left.1 hd (mem E hE _ h1 fun n => hpE _) (mem F hF _ h2 fun n => hqF _)
  obtain ⟨U, V, hU, hV, hEU, hFV, hUV⟩ := normal_separation isClosed_closure isClosed_closure hcl
  refine ⟨_, _, hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal,
    fun x hx => hEU (subset_closure (mem_image_of_mem _ hx)),
    fun x hx => hFV (subset_closure (mem_image_of_mem _ hx)), hUV.preimage _⟩

private theorem factor_G : IsRFactorizableGroup G := by
  classical
  intro f hf
  have hconst : ∀ z : L, ∃ c : ℝ, z ∉ G → ∀ᶠ l in atTop, ∀ h : repl z l ∈ G,
      f ⟨repl z l, h⟩ = c := by
    intro z
    by_cases hz : z ∈ G
    · exact ⟨0, fun h => (h hz).elim⟩
    obtain ⟨c, hc⟩ := eventually_const (fun l => f ⟨repl z l, repl_mem_G hz l⟩) fun g l hg =>
      (hf.tendsto _).comp (tendsto_subtype_rng.2 (tendsto_repl_conv z hg))
    exact ⟨c, fun _ => hc.mono fun l h _ => h⟩
  choose c hc using hconst
  let F : L → ℝ := fun z => if h : z ∈ G then f ⟨z, h⟩ else c z
  have hFG : ∀ x : G, F x = f x := fun x => dite_eq_left x.property
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.2 fun z => Metric.nhds_basis_closedBall.tendsto_right_iff.2
      fun ε hε => ?_
    let E : Set G := {x | ε ≤ dist (f x) (F z)}
    have hE : IsClosed E := isClosed_le continuous_const (hf.dist continuous_const)
    have hzE : z ∉ closure ((↑) '' E : Set L) := by
      intro h
      by_cases hz : z ∈ G
      · obtain ⟨x, hx, e⟩ := relClosed hE z h hz
        have h1 : f x = F z := (hFG x).symm.trans (congrArg F e)
        change ε ≤ dist (f x) (F z) at hx
        rw [h1, dist_self] at hx
        exact absurd hx (not_le.2 hε)
      obtain ⟨b, hb⟩ := eventually_atTop.1 (hc z hz)
      obtain ⟨l, hl, x, hx, e⟩ := repl_mem (sub_G E) (relClosed hE) h hz b
      have h1 := hb l hl.le (repl_mem_G hz l)
      obtain rfl : x = ⟨repl z l, repl_mem_G hz l⟩ := Subtype.ext e
      change ε ≤ dist (f ⟨repl z l, _⟩) (F z) at hx
      have h2 : F z = c z := dite_eq_right hz
      rw [h1, h2, dist_self] at hx
      exact absurd hx (not_le.2 hε)
    have hO : (closure ((↑) '' E : Set L))ᶜ ∈ 𝓝 z := isClosed_closure.isOpen_compl.mem_nhds hzE
    have hgood : ∀ x : G, (x : L) ∈ (closure ((↑) '' E : Set L))ᶜ → dist (f x) (F z) ≤ ε :=
      fun x hx => le_of_lt <| not_le.1 fun h => hx (subset_closure (mem_image_of_mem _ h))
    filter_upwards [interior_mem_nhds.2 hO] with y hy
    rw [Metric.mem_closedBall]
    have hy' := interior_subset hy
    by_cases hyG : y ∈ G
    · rw [hFG ⟨y, hyG⟩]
      exact hgood _ hy'
    have h1 : ∀ᶠ l in atTop, repl y l ∈ interior (closure ((↑) '' E : Set L))ᶜ :=
      (tendsto_repl y).eventually_mem (isOpen_interior.mem_nhds hy)
    obtain ⟨l, hl1, hl2⟩ := (h1.and (hc y hyG)).exists
    have h2 : F y = c y := dite_eq_right hyG
    rw [h2, ← hl2 (repl_mem_G hyG l)]
    exact hgood ⟨_, repl_mem_G hyG l⟩ (interior_subset hl1)
  obtain ⟨H, _, _, π, g, _, _, _, hπ, -, hg, he⟩ :=
    FreeBoolean.isRFactorizableGroup_of_lindelofSpace (G := L) F hF
  let ρ : G →* H := π.comp G.subtype
  have : SecondCountableTopology ρ.range := inferInstanceAs (SecondCountableTopology (range ρ))
  refine ⟨ρ.range, inferInstance, inferInstance, ρ.rangeRestrict, fun y => g y,
    inferInstance, inferInstance, this, ?_, ρ.rangeRestrict_surjective,
    hg.comp continuous_subtypeVal, fun x => ?_⟩
  · exact (hπ.comp continuous_subtypeVal).subtype_mk _
  · exact (hFG x).symm.trans (he x)

private theorem extent_G : topExtent G ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro _ ⟨D, hD, hd, rfl⟩
  refine le_aleph0_iff_set_countable.2 ?_
  let P : (n : ℕ) → Set G := fun n =>
    {x | x ∈ D ∧ ∃ a : Fin n → K, (∀ i, a i ≠ top) ∧ word n a = x}
  have hfin : ∀ n, (P n).Finite := by
    intro n
    by_contra hinf
    let e := Set.Infinite.natEmbedding _ hinf
    choose a ha hw using fun k => (e k).property.2
    obtain ⟨y, hy, φ, hφ, ht⟩ := seq_pi a ha
    let p : G := ⟨word n y, word_mem_G hy⟩
    have htx : Tendsto (fun k => (e (φ k) : G)) atTop (𝓝 p) := by
      rw [tendsto_subtype_rng]
      exact (((continuous_word n).tendsto y).comp ht).congr fun k => hw (φ k)
    have hp : p ∈ D := hD.mem_of_tendsto htx (Eventually.of_forall fun k => (e (φ k)).property.1)
    have : DiscreteTopology D := isDiscrete_iff_discreteTopology.1 hd
    have htD : Tendsto (fun k => (⟨e (φ k), (e (φ k)).property.1⟩ : D)) atTop (𝓝 ⟨p, hp⟩) :=
      tendsto_subtype_rng.2 htx
    rw [nhds_discrete, tendsto_pure] at htD
    obtain ⟨N, hN⟩ := eventually_atTop.1 htD
    have h1 : (e (φ (N + 1)) : G) = e (φ N) :=
      (congrArg Subtype.val (hN (N + 1) (Nat.le_succ N))).trans
        (congrArg Subtype.val (hN N le_rfl)).symm
    exact (hφ (Nat.lt_succ_self N)).ne' (e.injective (Subtype.ext h1))
  refine (countable_iUnion fun n => (hfin n).countable).mono fun x hx => ?_
  obtain ⟨a, ha, ht⟩ := exists_word_G x.property
  exact mem_iUnion.2 ⟨_, hx, a, ht, ha⟩

open Classical in
private theorem mem_closure_nat (k : K) (hk : k ≠ top) : k ∈ closure (range nat) := by
  rcases cases_K k with ⟨n, rfl⟩ | ⟨g, rfl⟩ | h
  · exact subset_closure (mem_range_self n)
  swap
  · exact (hk h).elim
  let f : Option (Iio g) → Filter ℕ := fun o =>
    cofinite ⊓ 𝓟 (A g \ o.elim ∅ fun b => A b.val)
  have hmono : ∀ b c : Iio g, b.val ≤ c.val → f (some c) ≤ f (some b) := by
    intro b c h
    refine le_inf inf_le_left (le_principal_iff.2 (mem_inf_principal.2 ?_))
    filter_upwards [(A_mono h).eventually_cofinite_notMem] with n hn hc
    exact ⟨hc.1, fun hb => hc.2 (not_not.1 fun h' => hn ⟨hb, h'⟩)⟩
  have hnone : ∀ o, f o ≤ f none := fun o =>
    inf_le_inf_left _ (principal_mono.2 fun _ hn => ⟨hn.1, notMem_empty _⟩)
  have hdir : Directed (· ≥ ·) f := by
    rintro (_ | b) (_ | c)
    · exact ⟨none, le_rfl, le_rfl⟩
    · exact ⟨some c, hnone _, le_rfl⟩
    · exact ⟨some b, le_rfl, hnone _⟩
    rcases le_total b.val c.val with h | h
    · exact ⟨some c, hmono b c h, le_rfl⟩
    · exact ⟨some b, le_rfl, hmono c b h⟩
  have : NeBot (⨅ o, f o) := by
    refine iInf_neBot_of_directed' hdir fun o => ?_
    refine Set.Infinite.cofinite_inf_principal_neBot ?_
    rcases o with _ | b
    · simpa only [Option.elim_none, sdiff_empty] using A_infinite g
    · exact A_strict b.property
  have h0 : ⨅ o, f o ≤ cofinite := (iInf_le f none).trans inf_le_left
  have h1 : Tendsto nat (⨅ o, f o) (𝓝 (ord g)) := by
    refine tendsto_K fun t => ?_
    rcases t with n | c
    · refine ((eventually_cofinite_ne n).filter_mono h0).mono fun m hm => ?_
      change decide (n = m) = false
      exact decide_eq_false hm.symm
    change ∀ᶠ m in _, decide (m ∈ A c) = decide (g ≤ c)
    by_cases hc : g ≤ c
    · have h2 : ∀ᶠ m in f none, m ∈ A c := by
        refine eventually_inf_principal.2 ?_
        filter_upwards [(A_mono hc).eventually_cofinite_notMem] with m hm hg
        exact not_not.1 fun h => hm ⟨hg.1, h⟩
      refine (h2.filter_mono (iInf_le f none)).mono fun m hm => ?_
      rw [decide_eq_true hc, decide_eq_true_eq]
      exact hm
    · have h2 : ∀ᶠ m in f (some ⟨c, not_le.1 hc⟩), m ∉ A c :=
        eventually_inf_principal.2 (Eventually.of_forall fun m hm => hm.2)
      refine (h2.filter_mono (iInf_le f _)).mono fun m hm => ?_
      rw [decide_eq_false hc, decide_eq_false_iff_not]
      exact hm
  exact mem_closure_of_tendsto h1 (Eventually.of_forall fun n => mem_range_self n)

private theorem separable_G : SeparableSpace G := by
  let Q : Set L := range fun l : List ℕ => (l.map fun n => letter (nat n)).prod
  have hQG : Q ⊆ G := by
    rintro _ ⟨l, rfl⟩
    refine list_prod_mem fun x hx => ?_
    obtain ⟨n, -, rfl⟩ := List.mem_map.1 hx
    exact par_letter_of_notMem (nat_ne_top n)
  have hdense : (G : Set L) ⊆ closure Q := by
    intro x hx
    obtain ⟨a, e, ht⟩ := exists_word_G hx
    suffices word _ a ∈ closure Q from e ▸ this
    have h1 : a ∈ closure (univ.pi fun _ : Fin (supp x).card => range nat) := by
      rw [closure_pi_set]
      exact fun i _ => mem_closure_nat _ (ht i)
    refine map_mem_closure (continuous_word _) h1 fun b hb => ?_
    choose n hn using fun i => hb i (mem_univ i)
    refine ⟨List.ofFn n, ?_⟩
    change ((List.ofFn n).map fun n => letter (nat n)).prod = ∏ i, letter (b i)
    rw [List.map_ofFn, List.prod_ofFn]
    exact Finset.prod_congr rfl fun i _ => by rw [← hn i]; rfl
  refine ⟨⟨(↑) ⁻¹' Q, (countable_range _).preimage Subtype.val_injective, fun x => ?_⟩⟩
  rw [closure_subtype, image_preimage_eq_of_subset (by rw [Subtype.range_coe]; exact hQG)]
  exact hdense x.property

private theorem not_lindelof_G : ¬ LindelofSpace G := by
  intro _
  let P : Set L := len 1 ∩ par univ ⁻¹' {Multiplicative.ofAdd 1}
  have hP : IsClosed P := (isCompact_len 1).isClosed.inter
    ((isClosed_discrete _).preimage (continuous_par isClopen_univ))
  let P' : Set G := (↑) ⁻¹' P
  have hL : IsLindelof P' := (hP.preimage continuous_subtypeVal).isLindelof
  let V : I ⊕ ℕ → Set G := fun t => (↑) ⁻¹' (par (t.elim (fun a => {k | coord (.inr a) k = true})
    (fun n => {k | coord (.inl n) k = true})) ⁻¹' {Multiplicative.ofAdd 1})
  have hV : ∀ t, IsOpen (V t) := fun t => by
    refine ((isOpen_discrete _).preimage (continuous_par ?_)).preimage continuous_subtypeVal
    rcases t with a | n
    · exact isClopen_coord _ _
    · exact isClopen_coord _ _
  have hletter : ∀ k : K, letter k ∈ P := fun k => by
    refine ⟨?_, par_letter_of_mem (mem_univ k)⟩
    change (FreeBoolean.support (FreeBoolean.ι k)).card ≤ 1
    rw [FreeBoolean.support_ι, Finset.card_singleton]
  have hcover : P' ⊆ ⋃ t, V t := by
    intro x hx
    have h1 : (supp (x : L)).card = 1 := by
      refine le_antisymm hx.1 (Finset.card_pos.2 (Finset.ne_empty_iff_nonempty.1 fun h => ?_))
      have h2 : (x : L) = 1 := by rw [← prod_letter (x : L), h, Finset.prod_empty]
      have h3 := hx.2
      rw [mem_preimage, h2, (par univ).map_one] at h3
      exact ofAdd_ne h3.symm
    obtain ⟨k, hk⟩ := Finset.card_eq_one.1 h1
    have hxk : (x : L) = letter k := by rw [← prod_letter (x : L), hk, Finset.prod_singleton]
    have hkt : k ≠ top := fun e =>
      mem_G.1 x.property (by rw [hk, e]; exact Finset.mem_singleton_self _)
    rcases cases_K k with ⟨n, rfl⟩ | ⟨g, rfl⟩ | h
    · refine mem_iUnion.2 ⟨.inr n, ?_⟩
      change par _ (x : L) = _
      rw [hxk]
      exact par_letter_of_mem (show coord (.inl n) (nat n) = true from decide_eq_true rfl)
    · refine mem_iUnion.2 ⟨.inl g, ?_⟩
      change par _ (x : L) = _
      rw [hxk]
      exact par_letter_of_mem (show coord (.inr g) (ord g) = true from decide_eq_true le_rfl)
    · exact (hkt h).elim
  obtain ⟨r, hr, hsub⟩ := hL.elim_countable_subcover V hV hcover
  have hc : (Sum.inl ⁻¹' r : Set I).Countable := hr.preimage Sum.inl_injective
  obtain ⟨g, hg⟩ := exists_gt_of_countable _ hc
  have hxG : letter (ord g) ∈ G := par_letter_of_notMem (ord_ne_top g)
  have := hsub (show (⟨_, hxG⟩ : G) ∈ P' from hletter _)
  obtain ⟨t, ht, h⟩ := mem_iUnion₂.1 this
  rcases t with a | n
  · have h1 : ord g ∈ {k | coord (.inr a) k = true} := by
      by_contra h2
      exact ofAdd_ne ((show par _ (letter (ord g)) = Multiplicative.ofAdd 1 from h).symm.trans
        (par_letter_of_notMem h2))
    exact not_lt_of_ge (show g ≤ a from of_decide_eq_true h1) (hg a ht)
  · have h1 : ord g ∈ {k | coord (.inl n) k = true} := by
      by_contra h2
      exact ofAdd_ne ((show par _ (letter (ord g)) = Multiplicative.ofAdd 1 from h).symm.trans
        (par_letter_of_notMem h2))
    exact Bool.noConfusion (show false = true from h1)

/-- There is, in ZFC, a normal separable ℝ-factorizable Hausdorff topological group of countable
extent which is not Lindelöf. -/
public theorem proved :
    ArhangelskiiTkachenkoGroups2.NormalSeparableRFactorizableCountableExtentNonLindelofZFC :=
  ⟨G, inferInstance, inferInstance, inferInstance, inferInstance, normal_G, separable_G,
    factor_G, extent_G, not_lindelof_G⟩

end

end TopologyByExample.OpenProblems.Resolved.TbeOp4957
