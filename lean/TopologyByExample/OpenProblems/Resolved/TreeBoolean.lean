/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LocalBoolean
import TopologyByExample.Theorems.Metacompactness
import Mathlib.Algebra.CharP.Two

/-!
# A locally paracompact quasitopological group that is not metacompact

The limit points are the sequences of natural numbers. The isolated points are the pairs `(s, l)`
such that any two sequences in the set `s` differ for the first time at `l`; the pair converges to
the members of `s` as `l` tends to infinity. By a diagonal argument this space is not metacompact.
Its Boolean group is a Hausdorff quasitopological group that contains the space as a closed
subspace, and it has a base of clopen paracompact sets.

This answers TBE-OP-4569, which comes from *Topological Groups and Related Structures* by
Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.TreeBoolean

open LocallyConstantRefinement LocalBoolean LocalBoolean.Space

private abbrev A : Type := ℕ → ℕ

/-- Sets of sequences that branch at one level. -/
private abbrev D : Type := {p : Set A × ℕ //
  ∀ a ∈ p.1, ∀ b ∈ p.1, a ≠ b → (∀ i < p.2, a i = b i) ∧ a p.2 ≠ b p.2}

private def inc (d : D) (a : A) : Prop := a ∈ d.val.1

private def lev (d : D) : ℕ := d.val.2

private theorem agree {d : D} {a b : A} (ha : inc d a) (hb : inc d b) {i : ℕ} (hi : i < lev d) :
    a i = b i := by
  by_cases h : a = b
  · rw [h]
  · exact (d.property a ha b hb h).1 i hi

private theorem differ {d : D} {a b : A} (ha : inc d a) (hb : inc d b) (h : a ≠ b) :
    a (lev d) ≠ b (lev d) := (d.property a ha b hb h).2

private def 𝓕 (a : A) : Filter D := comap lev atTop ⊓ 𝓟 {d | inc d a}

private theorem ev {a : A} {p : D → Prop} :
    (∀ᶠ d in 𝓕 a, p d) ↔ ∃ k, ∀ d, k ≤ lev d → inc d a → p d := by
  rw [𝓕, eventually_inf_principal, eventually_comap, eventually_atTop]
  exact ⟨fun ⟨k, hk⟩ ↦ ⟨k, fun d hd ↦ hk _ hd d rfl⟩, fun ⟨k, hk⟩ ↦
    ⟨k, fun b hb d hd ↦ hk d (hd ▸ hb)⟩⟩

private theorem gt (a : A) (n : ℕ) : ∀ᶠ d in 𝓕 a, n < lev d := ev.2 ⟨n + 1, fun _ h _ ↦ h⟩

private theorem ne (a : A) (d : D) : ∀ᶠ d' in 𝓕 a, d' ≠ d := by
  filter_upwards [gt a (lev d)] with d' h h'
  exact h.ne' (h' ▸ rfl)

private theorem inc_self (a : A) : ∀ᶠ d in 𝓕 a, inc d a := ev.2 ⟨0, fun _ _ h ↦ h⟩

private theorem avoid (a b : A) : ∀ᶠ d in 𝓕 a, inc d b → b = a := by
  by_cases h : b = a
  · exact Eventually.of_forall fun _ _ ↦ h
  · obtain ⟨i, hi⟩ := Function.ne_iff.1 h
    filter_upwards [gt a i, inc_self a] with d h1 h2 h3
    exact (hi (agree h3 h2 h1)).elim

private theorem avoid' (a : A) (s : D) : ∀ᶠ d in 𝓕 a, ∀ b, inc d b → b ≠ a → ¬ inc s b := by
  by_cases h : ∃ b, inc s b ∧ ∀ i ≤ lev s, b i = a i
  · obtain ⟨b₀, hb₀, h0⟩ := h
    filter_upwards [gt a (lev s), inc_self a, avoid a b₀] with d h1 h2 h3 b hb hba hsb
    refine hba ?_
    have : b = b₀ := by
      by_contra hne
      exact differ hsb hb₀ hne ((agree hb h2 h1).trans (h0 _ le_rfl).symm)
    exact this ▸ h3 (this ▸ hb)
  · filter_upwards [gt a (lev s), inc_self a] with d h1 h2 b hb _ hsb
    exact h ⟨b, hsb, fun i hi ↦ agree hb h2 (hi.trans_lt h1)⟩

private theorem far (a : A) (E : Finset D) (N : Finset A) : ∀ᶠ d in 𝓕 a, ∀ b, inc d b → b ≠ a →
    b ∉ N ∧ ∀ s ∈ E, ¬ inc s b := by
  filter_upwards [(Filter.eventually_all_finset N).2 fun b _ ↦ avoid a b,
    (Filter.eventually_all_finset E).2 fun s _ ↦ avoid' a s] with d h1 h2 b hb hba
  exact ⟨fun h ↦ hba (h1 b h hb), fun s hs ↦ h2 s hs b hb hba⟩

/-- Finite sets of pairs with different levels. -/
private def P : Set (Finset (D × A)) :=
  {g | (∀ p ∈ g, inc p.1 p.2) ∧ InjOn (fun p : D × A ↦ lev p.1) (g : Set (D × A))}

open Classical in
private theorem insert_mem (g : Finset (D × A)) (hg : g ∈ P) (a : A) :
    ∀ᶠ d in 𝓕 a, insert (d, a) g ∈ P := by
  filter_upwards [inc_self a, (Filter.eventually_all_finset g).2 fun p _ ↦ gt a (lev p.1)]
    with d h1 h2
  refine ⟨fun p hp ↦ ?_, ?_⟩
  · rcases Finset.mem_insert.1 hp with rfl | hp
    · exact h1
    · exact hg.1 p hp
  · rw [Finset.coe_insert]
    refine (injOn_insert fun h ↦ (h2 _ h).ne rfl).2 ⟨hg.2, ?_⟩
    rintro ⟨p, hp, hpd⟩
    exact (h2 p hp).ne hpd

private theorem uniq (E : Finset D) (α β : D → A) (h1 : ∀ d ∈ E, inc d (α d))
    (h2 : ∀ d ∈ E, inc d (β d)) (h3 : InjOn lev (E : Set D))
    (hs : ∑ d ∈ E, (Finsupp.single (α d) (1 : ZMod 2) + Finsupp.single (β d) 1) = 0) :
    ∀ d ∈ E, α d = β d := by
  classical
  by_contra! hcon
  obtain ⟨d', hd', hne'⟩ := hcon
  obtain ⟨d₀, hd₀, hmin⟩ := (E.filter fun d ↦ α d ≠ β d).exists_min_image lev
    ⟨d', Finset.mem_filter.2 ⟨hd', hne'⟩⟩
  obtain ⟨hd₀E, hne⟩ := Finset.mem_filter.1 hd₀
  let φ : (A →₀ ZMod 2) →+ ZMod 2 := parity {a | ∀ i ≤ lev d₀, a i = α d₀ i}
  have hφ (a : A) : φ (Finsupp.single a 1) = if ∀ i ≤ lev d₀, a i = α d₀ i then 1 else 0 := by
    refine (parity_e _ a).trans ?_
    congr
  have h4 := congrArg φ hs
  rw [map_sum, map_zero, Finset.sum_eq_single_of_mem d₀ hd₀E, map_add, hφ, hφ,
    ite_eq_left fun _ _ ↦ rfl,
    ite_eq_right fun h ↦ differ (h1 _ hd₀E) (h2 _ hd₀E) hne (h _ le_rfl).symm] at h4
  · exact one_ne_zero h4
  · intro d hd hdd
    rw [map_add]
    by_cases hab : α d = β d
    · rw [hab]
      exact CharTwo.add_self_eq_zero _
    · have h5 : lev d₀ < lev d := lt_of_le_of_ne (hmin d (Finset.mem_filter.2 ⟨hd, hab⟩))
        fun h ↦ hdd (h3 hd hd₀E h.symm)
      have h6 : (∀ i ≤ lev d₀, α d i = α d₀ i) ↔ ∀ i ≤ lev d₀, β d i = α d₀ i :=
        forall₂_congr fun i hi ↦ by rw [agree (h1 d hd) (h2 d hd) (hi.trans_lt h5)]
      rw [hφ, hφ, if_congr h6 rfl rfl]
      exact CharTwo.add_self_eq_zero _

/-- The combinatorial data of the tree. -/
private def S : Data 𝓕 where
  inc := inc
  P := P
  ne := ne
  inc_self := inc_self
  far := far
  empty_mem := ⟨by simp, by simp⟩
  mono g hg h hh := ⟨fun p hp ↦ hg.1 p (hh hp), hg.2.mono (Finset.coe_subset.2 hh)⟩
  inc_of_mem g hg := hg.1
  fst_inj g hg p hp q hq h := hg.2 hp hq (congrArg lev h)
  insert_mem g hg a := by
    filter_upwards [insert_mem g hg a] with d hd
    convert hd
  uniq E α β hα' hβ' hs := by
    classical
    have hα : E.image (fun d ↦ (d, α d)) ∈ P := by convert hα'
    have hβ : E.image (fun d ↦ (d, β d)) ∈ P := by convert hβ'
    refine uniq E α β (fun d hd ↦ hα.1 (d, α d) (Finset.mem_image_of_mem _ hd))
      (fun d hd ↦ hβ.1 (d, β d) (Finset.mem_image_of_mem _ hd)) (fun d hd d' hd' h ↦ ?_) hs
    exact congrArg Prod.fst (hα.2 (Finset.mem_coe.2 (Finset.mem_image_of_mem _ hd))
      (Finset.mem_coe.2 (Finset.mem_image_of_mem _ hd')) h)

/-- The diagonal argument. -/
private theorem exists_infinite (k : A → ℕ) :
    ∃ (x : A) (m : ℕ), {n | ∃ a : A, k a ≤ m ∧ (∀ i < m, a i = x i) ∧ a m = n}.Infinite := by
  by_contra! hfin
  have h1 (m : ℕ) (x : ∀ i, i < m → ℕ) :
      ∃ n, ¬ ∃ a : A, k a ≤ m ∧ (∀ i (hi : i < m), a i = x i hi) ∧ a m = n := by
    have h2 : {n | ∃ a : A, k a ≤ m ∧ (∀ i (hi : i < m), a i = x i hi) ∧ a m = n}.Finite := by
      refine (hfin (fun i ↦ if h : i < m then x i h else 0) m).subset ?_
      rintro n ⟨a, h1, h2, h3⟩
      exact ⟨a, h1, fun i hi ↦ by rw [h2 i hi, dite_eq_left hi], h3⟩
    exact h2.exists_notMem
  choose f hf using h1
  let x : ℕ → ℕ := Nat.lt_wfRel.wf.fix f
  have hx (m : ℕ) : x m = f m fun i _ ↦ x i := Nat.lt_wfRel.wf.fix_eq f m
  exact hf (k x) (fun i _ ↦ x i) ⟨x, le_rfl, fun _ _ ↦ rfl, hx (k x)⟩

private theorem not_metacompact : ¬ MetacompactSpace (Space 𝓕) := by
  intro h
  let N : A → Set (Space 𝓕) := fun a ↦ {x | x = lim a ∨ ∃ d, x = pt d ∧ inc d a}
  obtain ⟨V, hV, hVc, hVf, hVN⟩ := h.pointFinite_refinement
    (range N ∪ range fun d ↦ {pt d}) (by
      rintro _ (⟨a, rfl⟩ | ⟨d, rfl⟩)
      · exact (S.isClopen_lim a).isOpen
      · exact (S.isClopen_pt d).isOpen) (eq_univ_of_forall (Space.forall_iff.2
      ⟨fun d ↦ ⟨_, Or.inr ⟨d, rfl⟩, rfl⟩, fun a ↦ ⟨_, Or.inl ⟨a, rfl⟩, Or.inl rfl⟩⟩))
  have h1 (a : A) : ∃ v ∈ V, lim a ∈ v := mem_sUnion.1 (hVc.symm ▸ mem_univ _)
  choose v hvV hav using h1
  have hinj : Injective v := fun a b hab ↦ by
    obtain ⟨u, hu, hvu⟩ := hVN (v a) (hvV a)
    have ha := hvu (hav a)
    have hb := hvu (hab ▸ hav b)
    rcases hu with ⟨c, rfl⟩ | ⟨d, rfl⟩
    · have : ∀ a, lim a ∈ N c → a = c := by
        rintro a (h | ⟨d, h, -⟩)
        · exact lim_injective h
        · exact (pt_ne_lim h.symm).elim
      exact (this a ha).trans (this b hb).symm
    · exact (pt_ne_lim (show lim a = pt d from ha).symm).elim
  choose k hk using fun a ↦ ev.1 (Space.isOpen_iff.1 (hV _ (hvV a)) a (hav a))
  obtain ⟨x, m, hinf⟩ := exists_infinite k
  choose! c hc using fun n (hn : n ∈ {n | ∃ a : A, k a ≤ m ∧ (∀ i < m, a i = x i) ∧ a m = n}) ↦ hn
  have hcinj : InjOn c {n | ∃ a : A, k a ≤ m ∧ (∀ i < m, a i = x i) ∧ a m = n} :=
    fun n hn n' hn' h ↦ by rw [← (hc n hn).2.2, ← (hc n' hn').2.2, h]
  let d : D := ⟨(c '' {n | ∃ a : A, k a ≤ m ∧ (∀ i < m, a i = x i) ∧ a m = n}, m), by
    rintro _ ⟨n, hn, rfl⟩ _ ⟨n', hn', rfl⟩ hne
    refine ⟨fun i hi ↦ ((hc n hn).2.1 i hi).trans ((hc n' hn').2.1 i hi).symm, fun h ↦ hne ?_⟩
    rw [← (hc n hn).2.2.symm.trans (h.trans (hc n' hn').2.2)]⟩
  refine (hinf.image hcinj) (((hVf (pt d)).image Subtype.val).preimage hinj.injOn |>.subset ?_)
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨⟨_, hvV _⟩, hk _ d (hc n hn).1 ⟨n, hn, rfl⟩, rfl⟩

private theorem metacompact_of_isClosedEmbedding {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] (h : MetacompactSpace X) {i : Y → X} (hi : IsClosedEmbedding i) :
    MetacompactSpace Y := by
  refine ⟨fun U hU hc ↦ ?_⟩
  obtain ⟨V, hV, hVc, hVf, hVU⟩ := h.pointFinite_refinement
    {W | IsOpen W ∧ (i ⁻¹' W ∈ U ∨ Disjoint W (range i))} (fun W hW ↦ hW.1)
    (eq_univ_of_forall fun x ↦ by
      by_cases hx : x ∈ range i
      · obtain ⟨y, rfl⟩ := hx
        obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hc.symm ▸ mem_univ y)
        obtain ⟨W, hW, rfl⟩ := hi.isOpen_iff.1 (hU u hu)
        exact ⟨W, ⟨hW, Or.inl hu⟩, hyu⟩
      · exact ⟨(range i)ᶜ, ⟨hi.isClosed_range.isOpen_compl, Or.inr disjoint_compl_left⟩, hx⟩)
  refine ⟨{w | w.Nonempty ∧ ∃ v ∈ V, i ⁻¹' v = w}, ?_, ?_, fun y ↦ ?_, ?_⟩
  · rintro _ ⟨-, v, hv, rfl⟩
    exact (hV v hv).preimage hi.continuous
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hVc.symm ▸ mem_univ (i y))
    exact ⟨_, ⟨⟨y, hyv⟩, v, hv, rfl⟩, hyv⟩
  · refine Set.Finite.of_finite_image (f := Subtype.val) (((hVf (i y)).image
      fun v ↦ i ⁻¹' v.val).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨⟨w, _, v, hv, hvw⟩, hy, rfl⟩
    exact ⟨⟨v, hv⟩, show y ∈ i ⁻¹' v from hvw.symm ▸ hy, hvw⟩
  · rintro _ ⟨⟨y, hy⟩, v, hv, rfl⟩
    obtain ⟨W, ⟨-, hW⟩, hvW⟩ := hVU v hv
    exact ⟨_, hW.resolve_right fun h ↦ disjoint_left.1 h (hvW hy) ⟨y, rfl⟩, preimage_mono hvW⟩

/-- There is a Hausdorff quasitopological group in which each point has a neighbourhood with
metacompact closure, and which is not metacompact. -/
public theorem op4569 :
    ¬ ArhangelskiiTkachenkoGroups1.At325LocallyMetacompactQuasiGroupMetacompact := by
  intro h
  have h1 := h (Multiplicative (B (Space 𝓕))) quasi S.t2Space fun x ↦ by
    obtain ⟨U, h1, h2, h3⟩ := S.exists_nhd x
    have : ParacompactSpace (closure U : Set (Multiplicative (B (Space 𝓕)))) := h3.paracompactSpace
    exact ⟨U, h1, h2, inferInstance⟩
  have he : IsClosedEmbedding (e : Space 𝓕 → Multiplicative (B (Space 𝓕))) := S.isClosedEmbedding
  exact not_metacompact (metacompact_of_isClosedEmbedding h1 he)

end TopologyByExample.OpenProblems.Resolved.TreeBoolean
