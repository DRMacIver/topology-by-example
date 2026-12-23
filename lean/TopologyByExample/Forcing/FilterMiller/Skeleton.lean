/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Finite

/-!
# Skeletons of conditions

A condition is a big family `Z` with a set `S` of nodes, having a stem, such that each member of `Z`
above a node contains a step to another node. We go through all finite sets in the order of their
binary codes. A node at which the present condition has an extension with the same stem in a
given dense set is kept, with the nodes above it taken from such an extension. The other nodes
are deleted. The nodes which are kept form a condition again.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FilterMiller

open Set

/-- A family of finite sets together with a set of nodes. -/
@[ext] structure Pre where
  /-- The big family. -/
  Z : Set (Finset ℕ)
  /-- The nodes. -/
  S : Set (Finset ℕ)

/-- The pair `p` is a condition with stem `o`. -/
structure Cond (p : Pre) (o : Finset ℕ) : Prop where
  big : Big p.Z
  stem : o ∈ p.S
  ext : ∀ s ∈ p.S, Ext o s
  step : ∀ s ∈ p.S, ∀ z ∈ p.Z, Below s z → ∃ x ⊆ z, x.Nonempty ∧ s ∪ x ∈ p.S

/-- The order of the forcing. -/
structure Below' (q p : Pre) : Prop where
  refine : Refine q.Z p.Z
  sub : q.S ⊆ p.S

/-- The part of a pair above a node. -/
def above (s : Finset ℕ) (p : Pre) : Pre := ⟨{z ∈ p.Z | Below s z}, {t ∈ p.S | Ext s t}⟩

variable {p q r : Pre} {o s t u x z : Finset ℕ}

/-- The order is reflexive. -/
theorem Below'.refl (p : Pre) : Below' p p := ⟨.refl _, subset_rfl⟩

/-- The order is transitive. -/
theorem Below'.trans (h : Below' p q) (h' : Below' q r) : Below' p r :=
  ⟨h.refine.trans h'.refine, h.sub.trans h'.sub⟩

/-- The members of the big family of a condition are nonempty. -/
theorem Cond.nonempty (h : Cond p o) : ∀ z ∈ p.Z, z.Nonempty := fun z hz ↦ by
  by_contra h0
  obtain rfl := Finset.not_nonempty_iff_eq_empty.mp h0
  obtain ⟨x, hx, hx0, -⟩ := h.step o h.stem ∅ hz fun _ _ _ h ↦ absurd h (Finset.notMem_empty _)
  exact hx0.ne_empty (Finset.subset_empty.mp hx)

/-- A condition has only one stem. -/
theorem Cond.stem_unique (h : Cond p o) (h' : Cond p u) : o = u :=
  (h.ext _ h'.stem).antisymm (h'.ext _ h.stem)

/-- The part of a condition above a node is a condition with this node as its stem. -/
theorem Cond.above (h : Cond p o) (hs : s ∈ p.S) : Cond (above s p) s where
  big := h.big.above s
  stem := ⟨hs, .refl s⟩
  ext _ ht := ht.2
  step t ht z hz htz := by
    obtain ⟨x, hx, h0, hS⟩ := h.step t ht.1 z hz.1 htz
    exact ⟨x, hx, h0, hS, ht.2.trans (htz.mono hx).ext⟩

/-- The part above a node is below the pair. -/
theorem above_le (s : Finset ℕ) (p : Pre) : Below' (FilterMiller.above s p) p :=
  ⟨.of_subset fun _ h ↦ h.1, fun _ h ↦ h.1⟩

/-- Taking the part above a node preserves the order. -/
theorem above_mono (h : Below' q p) (s : Finset ℕ) :
    Below' (FilterMiller.above s q) (FilterMiller.above s p) := by
  refine ⟨fun z hz ↦ ?_, fun t ht ↦ ⟨h.sub ht.1, ht.2⟩⟩
  obtain ⟨y, hy, hyz⟩ := h.refine z hz.1
  exact ⟨y, ⟨hy, hz.2.mono hyz⟩, hyz⟩

/-- The parts above longer nodes are smaller. -/
theorem above_anti (h : Ext s t) (p : Pre) :
    Below' (FilterMiller.above t p) (FilterMiller.above s p) :=
  ⟨.of_subset fun _ hz ↦ ⟨hz.1, hz.2.anti h.1⟩, fun _ hu ↦ ⟨hu.1, h.trans hu.2⟩⟩

/-- Every condition has nodes longer than its stem, reaching beyond any bound. -/
theorem Cond.exists_longer (h : Cond p o) (m : ℕ) : ∃ t ∈ p.S, ∃ a ∈ t, m ≤ a ∧ a ∉ o := by
  obtain ⟨n, hn⟩ := exists_bound o
  obtain ⟨z, hz, -, hge, -⟩ := h.big 1 (fun _ ↦ 0) (fun _ ↦ Nat.one_pos) (max m n)
  obtain ⟨x, hx, ⟨a, ha⟩, hS⟩ := h.step o h.stem z hz
    (below_of_forall_ge hn fun a ha ↦ (le_max_right _ _).trans (hge a ha))
  have hma := hge a (hx ha)
  refine ⟨_, hS, a, Finset.mem_union_right _ ha, (le_max_left _ _).trans hma, fun hao ↦ ?_⟩
  exact absurd (hn a hao) (not_lt.mpr ((le_max_right _ _).trans hma))

/-- The number of nodes of `S` which `t` properly end extends. -/
noncomputable def rank (S : Set (Finset ℕ)) (t : Finset ℕ) : ℕ := by
  classical exact (t.powerset.filter fun s ↦ s ∈ S ∧ Ext s t ∧ s ≠ t).card

/-- The rank depends only on the nodes before the given one. -/
theorem rank_congr {S S' : Set (Finset ℕ)}
    (h : ∀ s, Ext s t → s ≠ t → (s ∈ S ↔ s ∈ S')) : rank S t = rank S' t := by
  classical
  unfold rank
  congr 1
  refine Finset.filter_congr fun s _ ↦ ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨(h s h2 h3).mp h1, h2, h3⟩,
    fun ⟨h1, h2, h3⟩ ↦ ⟨(h s h2 h3).mpr h1, h2, h3⟩⟩

/-- The rank of an immediate successor. -/
theorem rank_succ {S : Set (Finset ℕ)} (hs : s ∈ S) (hst : Ext s t) (hne : s ≠ t)
    (h : ∀ u ∈ S, Ext u t → u ≠ t → Ext u s) : rank S t = rank S s + 1 := by
  classical
  unfold rank
  rw [← Finset.card_insert_of_notMem (a := s) (by simp)]
  congr 1
  ext u
  simp only [Finset.mem_filter, Finset.mem_powerset, Finset.mem_insert]
  constructor
  · rintro ⟨-, h1, h2, h3⟩
    by_cases hu : u = s
    · exact .inl hu
    · exact .inr ⟨(h u h1 h2 h3).1, h1, h u h1 h2 h3, hu⟩
  · rintro (rfl | ⟨-, h1, h2, h3⟩)
    · exact ⟨hst.1, hs, hst, hne⟩
    · refine ⟨h2.1.trans hst.1, h1, h2.trans hst, ?_⟩
      rintro rfl
      exact h3 (h2.antisymm hst)

/-- The rank increases strictly along the nodes. -/
theorem rank_lt {S : Set (Finset ℕ)} (hs : s ∈ S) (hst : Ext s t) (hne : s ≠ t) :
    rank S s < rank S t := by
  classical
  unfold rank
  refine Finset.card_lt_card ⟨fun u hu ↦ ?_, fun h ↦ ?_⟩
  · simp only [Finset.mem_filter, Finset.mem_powerset] at hu ⊢
    refine ⟨hu.1.trans hst.1, hu.2.1, hu.2.2.1.trans hst, ?_⟩
    rintro rfl
    exact hu.2.2.2 (hu.2.2.1.antisymm hst)
  · have := @h s (by simpa using ⟨hst.1, hs, hst, hne⟩)
    simp at this

/-- One step of the construction at the node `t`, with `R` giving the extensions which may be
chosen and `D` the dense sets. -/
def Step (o : Finset ℕ) (R D : ℕ → Pre → Prop) (t : Finset ℕ) (p p' : Pre) : Prop :=
  ((t ∉ p.S ∨ t = o) ∧ p' = p) ∨
  (t ∈ p.S ∧ t ≠ o ∧ ((∃ d, R (rank p.S t) d ∧ Cond d t ∧ Below' d (above t p) ∧
      p' = ⟨d.Z, {s ∈ p.S | ¬ Ext t s} ∪ d.S⟩) ∨
    ((∀ d, D (rank p.S t) d → Cond d t → ¬ Below' d (above t p)) ∧ p' = ⟨p.Z, p.S \ {t}⟩)))

/-- A run of the construction. -/
structure Run (o : Finset ℕ) (R D : ℕ → Pre → Prop) (P : ℕ → Pre) : Prop where
  start : Cond (P 0) o
  step : ∀ n, Step o R D (fs n) (P n) (P (n + 1))

namespace Run

/-- The nodes which are kept. -/
def nodes (P : ℕ → Pre) : Set (Finset ℕ) := {s | s ∈ (P (code s + 1)).S}

/-- The sets containing members of the big families of all relevant steps. -/
def pool (P : ℕ → Pre) : Set (Finset ℕ) :=
  {z | z.Nonempty ∧ ∀ n, Below (fs n) z → ∃ y ∈ (P (n + 1)).Z, y ⊆ z}

/-- The result of the construction. -/
def result (P : ℕ → Pre) : Pre :=
  ⟨{z ∈ pool P | ∀ s ∈ nodes P, Below s z → ∃ x ⊆ z, x.Nonempty ∧ s ∪ x ∈ nodes P}, nodes P⟩

/-- The part of the construction above a node `s`, with all steps inside a set `A`. -/
def part (P : ℕ → Pre) (s : Finset ℕ) (A : Set ℕ) : Pre :=
  ⟨{z ∈ pool P | (∀ a ∈ z, a ∈ A) ∧ Below s z},
    {u ∈ (P (code s + 1)).S | Ext s u ∧ ∀ a ∈ u, a ∉ s → a ∈ A}⟩

variable {R D : ℕ → Pre → Prop} {P : ℕ → Pre} {n m l : ℕ}

/-- The property of the pairs of the construction: they behave like conditions at the nodes
which have not been considered yet. -/
private structure Good (o : Finset ℕ) (p : Pre) (n : ℕ) : Prop where
  big : Big p.Z
  nonempty : ∀ z ∈ p.Z, z.Nonempty
  stem : o ∈ p.S
  ext : ∀ s ∈ p.S, Ext o s
  step : ∀ s ∈ p.S, n ≤ code s → ∀ z ∈ p.Z, Below s z → ∃ x ⊆ z, x.Nonempty ∧ s ∪ x ∈ p.S

private theorem Good.cond (h : Good o p n) (ht : t ∈ p.S) (hn : n ≤ code t) :
    Cond (above t p) t where
  big := h.big.above t
  stem := ⟨ht, .refl t⟩
  ext _ ht := ht.2
  step s hs z hz hsz := by
    obtain ⟨x, hx, h0, hS⟩ := h.step s hs.1 (hn.trans hs.2.code_le) z hz.1 hsz
    exact ⟨x, hx, h0, hS, hs.2.trans (hsz.mono hx).ext⟩

private theorem code_lt_union (hx : x.Nonempty) (h : Below s x) : code s < code (s ∪ x) := by
  refine h.ext.code_lt fun he ↦ ?_
  obtain ⟨a, ha⟩ := hx
  have : a ∈ s := he ▸ Finset.mem_union_right _ ha
  exact lt_irrefl _ (h a this a ha)

private theorem Good.next {p' : Pre} (h : Good o p n) (hs : Step o R D (fs n) p p') :
    Good o p' (n + 1) ∧ Refine p'.Z p.Z ∧ p'.S ⊆ p.S := by
  rcases hs with ⟨-, rfl⟩ | ⟨ht, hto, ⟨d, -, hd, hle, rfl⟩ | ⟨-, rfl⟩⟩
  · exact ⟨{ h with step := fun s hs hn ↦ h.step s hs (by omega) }, .refl _, subset_rfl⟩
  · have hZ : Refine d.Z p.Z := hle.refine.trans (above_le _ _).refine
    have hS : d.S ⊆ p.S := hle.sub.trans (above_le _ _).sub
    refine ⟨⟨hd.big, hd.nonempty, .inl ⟨h.stem, fun he ↦ hto (he.antisymm (h.ext _ ht))⟩,
      fun s hs ↦ hs.elim (fun h' ↦ h.ext s h'.1) fun h' ↦ h.ext s (hS h'), ?_⟩, hZ,
      union_subset (fun _ h ↦ h.1) hS⟩
    rintro s (⟨hs, hns⟩ | hs) hn z hz hsz
    · obtain ⟨y, hy, hyz⟩ := hZ z hz
      obtain ⟨x, hx, h0, hu⟩ := h.step s hs (by omega) y hy (hsz.mono hyz)
      refine ⟨x, hx.trans hyz, h0, .inl ⟨hu, fun he ↦ ?_⟩⟩
      rcases he.linear (hsz.mono (hx.trans hyz)).ext with h' | h'
      · exact hns h'
      · have := h'.code_le
        simp only [code_fs] at this
        omega
    · obtain ⟨x, hx, h0, hu⟩ := hd.step s hs z hz hsz
      exact ⟨x, hx, h0, .inr hu⟩
  · refine ⟨⟨h.big, h.nonempty, ⟨h.stem, fun he ↦ hto he.symm⟩, fun s hs ↦ h.ext s hs.1, ?_⟩,
      .refl _, sdiff_subset⟩
    rintro s ⟨hs, -⟩ hn z hz hsz
    obtain ⟨x, hx, h0, hu⟩ := h.step s hs (by omega) z hz hsz
    refine ⟨x, hx, h0, hu, fun he ↦ ?_⟩
    have := code_lt_union h0 (hsz.mono hx)
    rw [show s ∪ x = fs n from he, code_fs] at this
    omega

private theorem good (h : Run o R D P) : ∀ n, Good o (P n) n
  | 0 => ⟨h.start.big, h.start.nonempty, h.start.stem, h.start.ext, fun s hs _ ↦ h.start.step s hs⟩
  | n + 1 => ((good h n).next (h.step n)).1

/-- The families of the construction refine each other. -/
theorem refine_succ (h : Run o R D P) (n : ℕ) : Refine (P (n + 1)).Z (P n).Z :=
  ((h.good n).next (h.step n)).2.1

/-- The sets of nodes of the construction decrease. -/
theorem sub_succ (h : Run o R D P) (n : ℕ) : (P (n + 1)).S ⊆ (P n).S :=
  ((h.good n).next (h.step n)).2.2

/-- The sets of nodes decrease over any number of steps. -/
theorem sub_le (h : Run o R D P) (hmn : m ≤ n) : (P n).S ⊆ (P m).S := by
  induction hmn with
  | refl => exact subset_rfl
  | step _ ih => exact (h.sub_succ _).trans ih

/-- The fate of a node is settled at its own step. -/
theorem mem_iff (h : Run o R D P) (hn : code s < n) : s ∈ (P n).S ↔ s ∈ nodes P := by
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih =>
    rw [← ih]
    refine ⟨fun hs ↦ h.sub_succ n hs, fun hs ↦ ?_⟩
    rcases h.step n with ⟨-, he⟩ | ⟨-, -, ⟨d, -, -, -, he⟩ | ⟨-, he⟩⟩
    · rwa [he]
    · rw [he]
      refine .inl ⟨hs, fun h' ↦ ?_⟩
      have := h'.code_le
      simp only [code_fs] at this
      omega
    · rw [he]
      refine ⟨hs, fun h' ↦ ?_⟩
      rw [show s = fs n from h', code_fs] at hn
      omega

/-- The stem is kept. -/
theorem stem_mem (h : Run o R D P) : o ∈ nodes P := (h.good _).stem

/-- All kept nodes end extend the stem. -/
theorem nodes_ext (h : Run o R D P) (hs : s ∈ nodes P) : Ext o s := (h.good _).ext s hs

/-- The kept nodes belong to all stages. -/
theorem nodes_sub (h : Run o R D P) : nodes P ⊆ (P n).S := fun s hs ↦ by
  have := (h.mem_iff (s := s) (n := max n (code s + 1)) (by omega)).mpr hs
  exact h.sub_le (le_max_left _ _) this

/-- A kept node other than the stem comes with an extension from the given set. -/
theorem exists_choice (h : Run o R D P) (hs : s ∈ nodes P) (hso : s ≠ o) :
    ∃ d, R (rank (nodes P) s) d ∧ Cond d s ∧ (P (code s + 1)).Z = d.Z ∧
      ∀ u, Ext s u → (u ∈ (P (code s + 1)).S ↔ u ∈ d.S) := by
  have hr : rank (P (code s)).S s = rank (nodes P) s :=
    rank_congr fun u hu hne ↦ h.mem_iff (hu.code_lt hne)
  have hstep := h.step (code s)
  rw [fs_code] at hstep
  rcases hstep with ⟨h' | h', he⟩ | ⟨-, -, ⟨d, hR, hd, -, he⟩ | ⟨-, he⟩⟩
  · exact (h' (h.nodes_sub hs)).elim
  · exact (hso h').elim
  · refine ⟨d, hr ▸ hR, hd, by rw [he], fun u hu ↦ ?_⟩
    rw [he]
    exact ⟨fun h ↦ h.resolve_left fun h ↦ h.2 hu, .inr⟩
  · have : s ∈ (P (code s + 1)).S := hs
    rw [he] at this
    exact (this.2 rfl).elim

/-- The pair above a kept node, just after its step, behaves like a condition. -/
theorem step_after (h : Run o R D P) (hs : s ∈ nodes P) (hu : u ∈ (P (code s + 1)).S)
    (hsu : Ext s u) (hz : z ∈ (P (code s + 1)).Z) (huz : Below u z) :
    ∃ x ⊆ z, x.Nonempty ∧ u ∪ x ∈ (P (code s + 1)).S := by
  by_cases hso : s = o
  · have hstep := h.step (code s)
    rw [fs_code] at hstep
    rcases hstep with ⟨-, he⟩ | ⟨-, h', -⟩
    · rw [he] at hu hz ⊢
      exact (h.good _).step u hu hsu.code_le z hz huz
    · exact (h' hso).elim
  obtain ⟨d, -, hd, hZ, hS⟩ := h.exists_choice hs hso
  obtain ⟨x, hx, h0, hx'⟩ := hd.step u ((hS u hsu).mp hu) z (hZ ▸ hz) huz
  exact ⟨x, hx, h0, (hS _ (hsu.trans (huz.mono hx).ext)).mpr hx'⟩

/-- The nodes above `t` are not changed as long as no node between `s` and `t` is kept. -/
theorem stable (h : Run o R D P) (hst : Ext s t) (hst' : s ≠ t)
    (hno : ∀ w ∈ nodes P, Ext s w → s ≠ w → Ext w t → w = t) (hn : code s < n) (hnt : n ≤ code t)
    (htu : Ext t u) : u ∈ (P n).S ↔ u ∈ (P (code s + 1)).S := by
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih =>
    rw [← ih (by omega)]
    have hu := htu.code_le
    rcases h.step n with ⟨-, he⟩ | ⟨-, -, ⟨d, -, hd, hle, he⟩ | ⟨-, he⟩⟩
    · rw [he]
    · by_cases hw : Ext (fs n) u
      · exfalso
        have hwt : Ext (fs n) t := (hw.linear htu).resolve_right fun h' ↦ by
          have := h'.code_le
          simp only [code_fs] at this
          omega
        have hsw : Ext s (fs n) := (hst.linear hwt).resolve_right fun h' ↦ by
          have := h'.code_le
          simp only [code_fs] at this
          omega
        have := hno (fs n) (by
          change fs n ∈ (P (code (fs n) + 1)).S
          rw [code_fs, he]
          exact .inr hd.stem) hsw (by rintro rfl; simp at hn) hwt
        rw [← this, code_fs] at hnt
        omega
      · rw [he]
        exact ⟨fun h ↦ (h.resolve_right fun h' ↦ hw (hd.ext u h')).1, fun h ↦ .inl ⟨h, hw⟩⟩
    · rw [he]
      refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun h' ↦ ?_⟩⟩
      rw [show u = fs n from h', code_fs] at hu
      omega

/-- Members of the pool above a finite set contain members of the families of earlier stages. -/
theorem pool_refine (hz : z ∈ pool P) (hs : ∀ a ∈ fs n, ∃ b ∈ s, a ≤ b)
    (hsz : Below s z) : ∃ y ∈ (P (n + 1)).Z, y ⊆ z :=
  hz.2 n fun a ha b hb ↦ let ⟨c, hc, hac⟩ := hs a ha; hac.trans_lt (hsz c hc b hb)

/-- The part of the construction above a kept node is a condition if its family is big. -/
theorem part_cond (h : Run o R D P) (hs : s ∈ nodes P) {A : Set ℕ}
    (hA : Big {z ∈ pool P | (∀ a ∈ z, a ∈ A) ∧ Below s z}) : Cond (part P s A) s where
  big := hA
  stem := ⟨hs, .refl s, fun _ h h' ↦ (h' h).elim⟩
  ext _ hu := hu.2.1
  step u hu z hz huz := by
    obtain ⟨y, hy, hyz⟩ := pool_refine (n := code s) (s := s) hz.1
      (fun a ha ↦ ⟨a, by simpa using ha, le_rfl⟩) hz.2.2
    obtain ⟨x, hx, h0, hx'⟩ := h.step_after hs hu.1 hu.2.1 hy (huz.mono hyz)
    refine ⟨x, hx.trans hyz, h0, hx', hu.2.1.trans (huz.mono (hx.trans hyz)).ext, fun a ha has ↦ ?_⟩
    rcases Finset.mem_union.mp ha with ha | ha
    · exact hu.2.2 a ha has
    · exact hz.2.1 a (hyz (hx ha))

/-- Inside a set `A` for which the dense sets can be met, there is a step from each kept node
to another one. -/
theorem exists_node (h : Run o R D P) (hcut : ∀ j d t, D j d → Cond d t → D j (above t d))
    (hs : s ∈ nodes P) {A : Set ℕ}
    (hd : ∀ j, ∃ d t, D j d ∧ Cond d t ∧ t ≠ s ∧ Below' d (part P s A)) :
    ∃ t ∈ nodes P, Ext s t ∧ t ≠ s ∧ ∀ a ∈ t, a ∉ s → a ∈ A := by
  obtain ⟨d, t, hD, hdt, hts, hle⟩ := hd (rank (nodes P) s + 1)
  obtain ⟨htS, hst, htA⟩ := hle.sub hdt.stem
  by_cases hno : ∃ w ∈ nodes P, Ext s w ∧ s ≠ w ∧ Ext w t ∧ w ≠ t
  · obtain ⟨w, hw, h1, h2, h3, -⟩ := hno
    exact ⟨w, hw, h1, h2.symm, fun a ha ↦ htA a (h3.1 ha)⟩
  push Not at hno
  have hlt := hst.code_lt hts.symm
  have hr : rank (P (code t)).S t = rank (nodes P) s + 1 := by
    rw [rank_congr fun u hu hne ↦ h.mem_iff (hu.code_lt hne)]
    refine rank_succ hs hst hts.symm fun u hu h1 h2 ↦ ?_
    by_cases he : s = u
    · exact he ▸ .refl s
    · exact (h1.linear hst).resolve_right fun h3 ↦ h2 (hno u hu h3 he h1)
  have htn : t ∈ (P (code t)).S := by
    refine (h.stable hst hts.symm hno hlt le_rfl (.refl t)).mpr htS
  have hle' : Below' (above t d) (above t (P (code t))) := by
    refine ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨y, hy, hyz⟩ := hle.refine z hz.1
      have hty := hz.2.mono hyz
      obtain ⟨n, hn⟩ : ∃ n, code t = n + 1 := ⟨code t - 1, by omega⟩
      obtain ⟨w, hw, hwy⟩ := pool_refine (n := n) (s := t) hy.1 (fun a ha ↦ by
        have := exists_le_of_code_le (show n ≤ code t by omega) ha
        simpa using this) hty
      rw [hn]
      exact ⟨w, ⟨hw, hty.mono hwy⟩, hwy.trans hyz⟩
    · exact ⟨(h.stable hst hts.symm hno hlt le_rfl hu.2).mpr (hle.sub hu.1).1, hu.2⟩
  have hto : t ≠ o := by
    rintro rfl
    exact hts ((h.nodes_ext hs).antisymm hst)
  have hstep := h.step (code t)
  rw [fs_code] at hstep
  have htk : t ∈ nodes P := by
    rcases hstep with ⟨h' | h', -⟩ | ⟨-, -, ⟨c, -, hc, -, he⟩ | ⟨hb, -⟩⟩
    · exact (h' htn).elim
    · exact (hto h').elim
    · change t ∈ (P (code t + 1)).S
      rw [he]
      exact .inr hc.stem
    · exact (hb _ (hr ▸ hcut _ _ _ hD hdt) (hdt.above hdt.stem) hle').elim
  exact ⟨t, htk, hst, hts, htA⟩

/-- Every set of the ultrafilter has a finite part whose finite supersets, with the same least
element, belong to the pool. -/
theorem exists_core {U : Ultrafilter ℕ} (hU : ∀ A ∈ U, ∀ n, Big (inside (P n).Z A)) {A : Set ℕ}
    (hA : A ∈ U) (m : ℕ) : ∃ a ∈ A, m ≤ a ∧ ∃ z : Finset ℕ, a ∈ z ∧ (∀ b ∈ z, b ∈ A ∧ a ≤ b) ∧
      ∀ e : Finset ℕ, z ∪ e ∈ pool P := by
  classical
  have ht (n : ℕ) : A ∩ {a | n ≤ a} ∈ U :=
    Filter.inter_mem hA (tail_mem (Z := (P 0).Z) (fun A hA _ ↦ hU A hA 0) n)
  obtain ⟨a, haA, ham⟩ := Ultrafilter.nonempty_of_mem (ht m)
  have h (n : ℕ) : ∃ y ∈ (P (n + 1)).Z, ∀ b ∈ y, b ∈ A ∧ a ≤ b := by
    obtain ⟨y, hy, -⟩ := hU _ (ht a) (n + 1) 1 (fun _ ↦ 0) (fun _ ↦ Nat.one_pos) 0
    exact ⟨y, hy.1, hy.2⟩
  choose y hy hyA using h
  refine ⟨a, haA, ham, insert a ((Finset.range (2 ^ a)).biUnion y), Finset.mem_insert_self _ _,
    fun b hb ↦ ?_, fun e ↦ ⟨⟨a, by simp⟩, fun n hn ↦ ?_⟩⟩
  · rcases Finset.mem_insert.mp hb with rfl | hb
    · exact ⟨haA, le_rfl⟩
    · obtain ⟨n, -, hb⟩ := Finset.mem_biUnion.mp hb
      exact hyA n b hb
  · have hlt : n < 2 ^ a := lt_two_pow fun b hb ↦ hn b hb a (by simp)
    refine ⟨y n, hy n, fun b hb ↦ Finset.mem_union_left _ (Finset.mem_insert_of_mem ?_)⟩
    exact Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr hlt, hb⟩

/-- The members of the pool inside a set of the ultrafilter are big. -/
theorem pool_big {U : Ultrafilter ℕ} (hU : ∀ A ∈ U, ∀ n, Big (inside (P n).Z A)) {A : Set ℕ}
    (hA : A ∈ U) (s : Finset ℕ) : Big {z ∈ pool P | (∀ a ∈ z, a ∈ A) ∧ Below s z} := by
  intro k c hc m
  obtain ⟨v, hv⟩ := exists_class U hc
  obtain ⟨l, hl⟩ := exists_bound s
  obtain ⟨a, -, ham, z, haz, hz, hp⟩ := exists_core hU (Filter.inter_mem hA hv) (max m l)
  refine ⟨z, ⟨by simpa using hp ∅, fun b hb ↦ (hz b hb).1.1, below_of_forall_ge hl fun b hb ↦ ?_⟩,
    ⟨a, haz⟩, fun b hb ↦ ?_, v, fun b hb ↦ (hz b hb).1.2⟩
  · exact ((le_max_right _ _).trans ham).trans (hz b hb).2
  · exact ((le_max_left _ _).trans ham).trans (hz b hb).2

/-- The kept nodes and the pool give a condition, provided that bigness can be tested on the
colourings with classes in a family `𝒜`, for which the dense sets can be met. -/
theorem result_cond (h : Run o R D P) (hcut : ∀ j d t, D j d → Cond d t → D j (above t d))
    {𝒜 : Set (Set ℕ)}
    (hd : ∀ s ∈ nodes P, ∀ A ∈ 𝒜, ∀ a : ℕ, Cond (part P s (A ∩ {b | a < b})) s → ∀ j,
      ∃ d t, D j d ∧ Cond d t ∧ t ≠ s ∧ Below' d (part P s (A ∩ {b | a < b})))
    (hbig : (∀ (k : ℕ) (c : ℕ → ℕ), (∀ n, c n < k) → (∀ v, {a | c a = v} ∈ 𝒜) → ∀ m : ℕ,
      ∃ z ∈ (result P).Z, z.Nonempty ∧ (∀ a ∈ z, m ≤ a) ∧ ∃ v, ∀ a ∈ z, c a = v) →
      Big (result P).Z) : Cond (result P) o where
  big := by
    classical
    obtain ⟨U, hU⟩ := exists_ultrafilter (fun n ↦ (h.good n).big) h.refine_succ
      fun n ↦ (h.good n).nonempty
    refine hbig fun k c hc h𝒜 m ↦ ?_
    obtain ⟨v, hv⟩ := exists_class U hc
    obtain ⟨a, -, ham, z, haz, hz, hp⟩ := exists_core hU hv m
    let A := {b | c b = v} ∩ {b | a < b}
    have hA : A ∈ U := Filter.inter_mem hv
      (tail_mem (Z := (P 0).Z) (fun A hA _ ↦ hU A hA 0) (a + 1))
    have hx (s : Finset ℕ) : ∃ x : Finset ℕ, (∀ b ∈ x, b ∈ A) ∧
        (s ∈ nodes P → x.Nonempty ∧ s ∪ x ∈ nodes P) := by
      by_cases hs : s ∈ nodes P
      · obtain ⟨t, ht, hst, hts, htA⟩ := h.exists_node hcut hs
          (hd s hs _ (h𝒜 v) a (h.part_cond hs (pool_big hU hA s)))
        refine ⟨t \ s, fun b hb ↦ ?_, fun _ ↦ ⟨?_, ?_⟩⟩
        · exact htA b (Finset.mem_sdiff.mp hb).1 (Finset.mem_sdiff.mp hb).2
        · exact Finset.sdiff_nonempty.mpr fun h' ↦ hts (h'.antisymm hst.1)
        · rwa [Finset.union_sdiff_of_subset hst.1]
      · exact ⟨∅, by simp, fun h ↦ (hs h).elim⟩
    choose x hxA hx using hx
    let e := (Finset.range (2 ^ a)).biUnion fun n ↦ x (fs n)
    have he : ∀ b ∈ e, b ∈ A := fun b hb ↦ by
      obtain ⟨n, -, hb⟩ := Finset.mem_biUnion.mp hb
      exact hxA _ b hb
    refine ⟨z ∪ e, ⟨hp e, fun s hs hsz ↦ ?_⟩, ⟨a, Finset.mem_union_left _ haz⟩, fun b hb ↦ ?_, v,
      fun b hb ↦ ?_⟩
    · refine ⟨x s, fun b hb ↦ Finset.mem_union_right _ (Finset.mem_biUnion.mpr
        ⟨code s, Finset.mem_range.mpr ?_, by simpa using hb⟩), (hx s hs).1, (hx s hs).2⟩
      exact lt_two_pow fun b hb ↦ hsz b (by simpa using hb) a (Finset.mem_union_left _ haz)
    · rcases Finset.mem_union.mp hb with hb | hb
      · exact ham.trans (hz b hb).2
      · exact ham.trans (he b hb).2.le
    · rcases Finset.mem_union.mp hb with hb | hb
      · exact (hz b hb).1
      · exact (he b hb).1
  stem := h.stem_mem
  ext _ hs := h.nodes_ext hs
  step _ hs _ hz hsz := hz.2 _ hs hsz

/-- The result is below the first pair. -/
theorem result_le (h : Run o R D P) : Below' (result P) (P 0) where
  refine z hz := by
    obtain ⟨y, hy, hyz⟩ := hz.1.2 0 (by simp [fs, below_empty])
    obtain ⟨x, hx, hxy⟩ := h.refine_succ 0 y hy
    exact ⟨x, hx, hxy.trans hyz⟩
  sub := h.nodes_sub

/-- Above each kept node other than the stem the result is below the chosen extension. -/
theorem result_above (h : Run o R D P) (hs : s ∈ (result P).S) (hso : s ≠ o) :
    ∃ d, R (rank (result P).S s) d ∧ Cond d s ∧ Below' (above s (result P)) d := by
  obtain ⟨d, hR, hd, hZ, hS⟩ := h.exists_choice hs hso
  refine ⟨d, hR, hd, fun z hz ↦ ?_, fun u hu ↦ (hS u hu.2).mp (h.nodes_sub hu.1)⟩
  rw [← hZ]
  exact hz.1.1.2 (code s) (by simpa using hz.2)

end Run

/-- In every condition below `q` there are nodes of any rank for the nodes of `q`. -/
theorem exists_rank (hr : Cond r u) (hrq : r.S ⊆ q.S) (n : ℕ) :
    ∃ s ∈ r.S, n ≤ rank q.S s ∧ s ≠ u := by
  induction n with
  | zero =>
    obtain ⟨t, ht, a, ha, -, hau⟩ := hr.exists_longer 0
    exact ⟨t, ht, Nat.zero_le _, fun h ↦ hau (h ▸ ha)⟩
  | succ n ih =>
    obtain ⟨s, hs, hn, hsu⟩ := ih
    obtain ⟨t, ht, a, ha, -, has⟩ := (hr.above hs).exists_longer 0
    have hne : s ≠ t := fun h ↦ has (h ▸ ha)
    exact ⟨t, ht.1, hn.trans_lt (rank_lt (hrq hs) ht.2 hne), fun h ↦ hne (ht.2.antisymm
      (h ▸ hr.ext s hs))⟩

/-- A node without predecessors has rank zero. -/
theorem rank_eq_zero {S : Set (Finset ℕ)} (h : ∀ u ∈ S, Ext u t → u = t) : rank S t = 0 := by
  classical
  unfold rank
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  exact fun u _ ⟨hu, h1, h2⟩ ↦ h2 (h u hu h1)

/-- The predecessors of a node take all smaller ranks. -/
theorem exists_rank_eq {S : Set (Finset ℕ)} {t : Finset ℕ} (ht : t ∈ S) {n : ℕ}
    (hn : n ≤ rank S t) : ∃ s ∈ S, Ext s t ∧ rank S s = n := by
  classical
  induction hc : code t using Nat.strong_induction_on generalizing t with
  | _ c ih =>
    rcases hn.eq_or_lt with h | h
    · exact ⟨t, ht, .refl t, h.symm⟩
    have hne : (t.powerset.filter fun s ↦ s ∈ S ∧ Ext s t ∧ s ≠ t).Nonempty := by
      rw [← Finset.card_pos]
      exact (Nat.zero_le n).trans_lt h
    obtain ⟨s, hs, hmax⟩ := Finset.exists_max_image _ code hne
    simp only [Finset.mem_filter, Finset.mem_powerset] at hs hmax
    obtain ⟨-, hs, hst, hne⟩ := hs
    have hr := rank_succ hs hst hne fun u hu h1 h2 ↦ by
      rcases h1.linear hst with h3 | h3
      · exact h3
      · by_cases he : s = u
        · exact he ▸ .refl s
        · exact absurd (hmax u ⟨h1.1, hu, h1, h2⟩) (not_le.mpr (h3.code_lt he))
    obtain ⟨u, hu, hus, h⟩ := ih _ (hc ▸ hst.code_lt hne) hs (by omega) rfl
    exact ⟨u, hu, hus.trans hst, h⟩

end TopologyByExample.Forcing.FilterMiller
