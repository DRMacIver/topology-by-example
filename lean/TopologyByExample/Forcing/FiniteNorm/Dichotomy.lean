/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Conditions
import TopologyByExample.Forcing.FiniteNorm.Merge

/-!
# One step decides

Let `E` be an open set of conditions. Suppose that, along an increasing sequence of numbers, each
part of a condition `q` either has all its parts above longer nodes in `E`, or has no extension
with the same stem and this property. Then `q` has an extension with the same stem
which has all its parts above longer nodes in `E`, or an extension with the same stem which has no
extension at all in `E`.

The main point is that a node is good as soon as the steps to good nodes meet a good family. This
uses the merging lemma for good sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FiniteNorm

open FilterMiller

/-! ### Pseudo-intersections -/

section Pseudo

variable {Z : ℕ → Set (Finset ℕ)}

/-- The interval from `n` to `v` contains members of `Z n` with norm `n`. -/
def Wide (Z : ℕ → Set (Finset ℕ)) (n v : ℕ) : Prop :=
  ∃ b F, n ≤ b ∧ Nor n b (fam F) ∧ ∀ c ∈ F, fs c ∈ Z n ∧ (fs c).Nonempty ∧ ∀ a ∈ fs c, b ≤ a ∧ a < v

/-- The members of `Z n` in the first wide interval from `n`, for all `n`. -/
def pseudo (Z : ℕ → Set (Finset ℕ)) : Set (Finset ℕ) :=
  {z | z.Nonempty ∧ ∃ n, z ∈ Z n ∧ ∀ a ∈ z, n ≤ a ∧ ∀ v, Wide Z n v → a < v}

/-- Good sets have wide intervals. -/
theorem exists_wide (h : ∀ n, Good (Z n)) (n : ℕ) : ∃ v, Wide Z n v := by
  obtain ⟨b, hb, N, hN, hN', hn⟩ := h n n n
  obtain ⟨F, rfl⟩ := exists_fam N
  obtain ⟨v, hv⟩ := exists_bound ((fam F).biUnion id)
  refine ⟨v, b, F, hb, hn, fun c hc ↦ ?_⟩
  have hc' : fs c ∈ fam F := by simpa using hc
  exact ⟨hN _ hc', (hN' _ hc').1, fun a ha ↦ ⟨(hN' _ hc').2 a ha,
    hv a (Finset.mem_biUnion.mpr ⟨_, hc', ha⟩)⟩⟩

/-- The pseudo-intersection of good sets is good. -/
theorem good_pseudo (h : ∀ n, Good (Z n)) : Good (pseudo Z) := by
  classical
  intro m b₀
  let n := max m b₀
  have hw := exists_wide h n
  obtain ⟨b, F, hb, hn, hF⟩ := Nat.find_spec hw
  refine ⟨b, (le_max_right m b₀).trans hb, fam F, fun z hz ↦ ?_, fun z hz ↦ ?_,
    hn.anti (le_max_left _ _)⟩
  all_goals
    have hz' := hF _ (mem_fam.mp hz)
    rw [fs_code] at hz'
  · exact ⟨hz'.2.1, n, hz'.1, fun a ha ↦ ⟨hb.trans (hz'.2.2 a ha).1, fun v hv ↦
      (hz'.2.2 a ha).2.trans_le (Nat.find_min' hw hv)⟩⟩
  · exact ⟨hz'.2.1, fun a ha ↦ (hz'.2.2 a ha).1⟩

/-- Almost all members of the pseudo-intersection belong to each of the sets. -/
theorem pseudo_sub (h : ∀ n, Good (Z n)) (hZ : Antitone Z) (n : ℕ) :
    ∃ b, ∀ z ∈ pseudo Z, (∀ a ∈ z, b ≤ a) → z ∈ Z n := by
  choose v hv using exists_wide h
  refine ⟨(Finset.range n).sup v, fun z ⟨⟨a, ha⟩, k, hk, hz⟩ hge ↦ ?_⟩
  refine hZ (not_lt.mp fun hkn ↦ ?_) hk
  exact absurd ((hz a ha).2 _ (hv k)) (not_lt.mpr
    ((Finset.le_sup (f := v) (Finset.mem_range.mpr hkn)).trans (hge a ha)))

end Pseudo

/-! ### Settled nodes -/

/-- All parts of `C` above nodes other than `t` are in `E`. -/
def AllIn (E : Pre → Prop) (C : Pre) (t : Finset ℕ) : Prop := ∀ u ∈ C.S, u ≠ t → E (above u C)

/-- The set `E` contains all parts of `C` above nodes other than the stem `t`, or no
extension with the same stem has this property or belongs to `E'`. -/
def Decided (R E E' : Pre → Prop) (t : Finset ℕ) (C : Pre) : Prop :=
  AllIn E C t ∨ ∀ C', R C' → FCond C' t → FLe C' C → ¬ AllIn E C' t ∧ ¬ E' C'

/-- The node `s` of `q` has its part beyond the number `v j` in `E`, apart from `s` itself. -/
def Settled (E : Pre → Prop) (q : Pre) (v : ℕ → ℕ) (s : Finset ℕ) (j : ℕ) : Prop :=
  s ∈ q.S ∧ (∀ a ∈ s, a < v j) ∧ AllIn E (part s (v j) q) s

/-- The steps from `t` beyond `v i` to settled nodes. -/
def steps (E : Pre → Prop) (q : Pre) (v : ℕ → ℕ) (t : Finset ℕ) (i : ℕ) : Set (Finset ℕ) :=
  {x | x.Nonempty ∧ (∀ a ∈ x, v i ≤ a) ∧ ∃ j, Settled E q v (t ∪ x) j}

/-- The condition obtained by merging the steps to settled nodes with the steps from these. -/
def merged (E : Pre → Prop) (q : Pre) (v : ℕ → ℕ) (t : Finset ℕ) (i : ℕ) : Pre :=
  ⟨{z | (∃ y ∈ q.Z, ((∀ a ∈ y, v i ≤ a) ∧ ∃ x ∈ steps E q v t i, x ⊆ y) ∧ y ⊆ z) ∧
      ∃ x ∈ steps E q v t i, ∃ y : Finset ℕ, (y.Nonempty ∧ ∃ j, Settled E q v (t ∪ x) j ∧
        (∀ a ∈ y, v j ≤ a) ∧ t ∪ x ∪ y ∈ q.S) ∧ x ⊆ z ∧ y ⊆ z ∧ ∀ a ∈ x, ∀ b ∈ y, a < b},
    {u | u = t ∨ u ∈ q.S ∧ ∃ x ∈ steps E q v t i, ∃ j, Settled E q v (t ∪ x) j ∧ u ≠ t ∪ x ∧
      low (v j) u = t ∪ x}⟩

/-- The nodes without settled initial segments. -/
def unsettled (E : Pre → Prop) (q : Pre) (v : ℕ → ℕ) : Set (Finset ℕ) :=
  {u | u ∈ q.S ∧ ∀ s ∈ q.S, Ext s u → ∀ j, ¬ Settled E q v s j}

/-- The members of the family without steps from short unsettled nodes to settled nodes. -/
def avoid (E : Pre → Prop) (q : Pre) (v : ℕ → ℕ) (n : ℕ) : Set (Finset ℕ) :=
  {z | z ∈ q.Z ∧ ∀ t ∈ unsettled E q v, (∀ a ∈ t, a < n) → ∀ x ⊆ z, x.Nonempty → Below t x →
    ∀ j, ¬ Settled E q v (t ∪ x) j}

/-- The condition without settled nodes. -/
def pruned (E : Pre → Prop) (q : Pre) (v : ℕ → ℕ) : Pre :=
  ⟨pseudo (avoid E q v), unsettled E q v⟩

section Dichotomy

variable {R E E' : Pre → Prop} {q r : Pre} {v : ℕ → ℕ} {o s t : Finset ℕ} {i j k : ℕ}

/-- The data for the dichotomy: `R` is the class of pairs which are considered, `E` and `E'` are
open sets of conditions with `E ⊆ E'`, and all parts of `q` along the sequence `v` are decided. -/
structure Setting (R E E' : Pre → Prop) (q : Pre) (o : Finset ℕ) (v : ℕ → ℕ) : Prop where
  cond : FCond q o
  mono : StrictMono v
  sub : ∀ C, E C → E' C
  open_left : ∀ C C' u, E C → R C' → FCond C' u → FLe C' C → E C'
  open_right : ∀ C C' u, E' C → R C' → FCond C' u → FLe C' C → E' C'
  real_above : ∀ C u, R C → R (above u C)
  real_part : ∀ C t w, R C → R (part t w C)
  real : R q
  real_merged : ∀ t i, R (merged E q v t i)
  real_pruned : R (pruned E q v)
  decided : ∀ i, ∀ t ∈ q.S, (∀ a ∈ t, a < v i) → Decided R E E' t (part t (v i) q)

namespace Setting

variable (h : Setting R E E' q o v)
include h

/-- Settled nodes remain settled for larger bounds. -/
theorem settled_mono (hs : Settled E q v s j) (hjk : j ≤ k) : Settled E q v s k := by
  have hv := h.mono.monotone hjk
  have hle := part_anti hs.2.1 hv q
  have hsk : ∀ a ∈ s, a < v k := fun a ha ↦ (hs.2.1 a ha).trans_le hv
  refine ⟨hs.1, hsk, fun u hu hus ↦ ?_⟩
  exact h.open_left _ _ u (hs.2.2 u (hle.sub hu) hus) (h.real_above _ _ (h.real_part _ _ _ h.real))
    ((h.cond.part hs.1 hsk).above hu) (hle.above u)

/-- A node is settled for all bounds above it or for none. -/
theorem settled_iff (hs : Settled E q v s j) (hk : ∀ a ∈ s, a < v k) : Settled E q v s k := by
  rcases le_total j k with hjk | hkj
  · exact h.settled_mono hs hjk
  · refine ⟨hs.1, hk, (h.decided k s hs.1 hk).resolve_right fun hn ↦ ?_⟩
    exact (hn _ (h.real_part _ _ _ h.real) (h.cond.part hs.1 hs.2.1)
      (part_anti hk (h.mono.monotone hkj) q)).1 hs.2.2

/-- Merging gives a condition. -/
theorem merged_spec (ht : t ∈ q.S) (htv : ∀ a ∈ t, a < v i)
    (hg : Good {z ∈ q.Z | (∀ a ∈ z, v i ≤ a) ∧ ∃ x ∈ steps E q v t i, x ⊆ z}) :
    FCond (merged E q v t i) t ∧ FLe (merged E q v t i) (part t (v i) q) ∧
      AllIn E (merged E q v t i) t := by
  have hbelow {x} (hx : x ∈ steps E q v t i) : Below t x := below_of_forall_ge htv hx.2.1
  have hlow {x u j} (hx : x ∈ steps E q v t i) (hs : Settled E q v (t ∪ x) j)
      (hu : low (v j) u = t ∪ x) : low (v i) u = t := by
    obtain ⟨a, ha⟩ := hx.1
    have hij : v i ≤ v j := (hx.2.1 a ha).trans (hs.2.1 a (Finset.mem_union_right _ ha)).le
    rw [← low_low hij, hu, low_union hx.2.1, low_eq htv]
  have hS : (merged E q v t i).S ⊆ (part t (v i) q).S := by
    rintro u (rfl | ⟨hu, x, hx, j, hs, -, hul⟩)
    exacts [⟨ht, low_eq htv⟩, ⟨hu, hlow hx hs hul⟩]
  have hle : FLe (merged E q v t i) (part t (v i) q) :=
    ⟨⟨0, fun z ⟨⟨y, hy, hy', hyz⟩, _⟩ _ ↦ ⟨y, ⟨hy, hy'.1⟩, hyz⟩⟩, hS⟩
  have hgood : Good (merged E q v t i).Z := by
    choose! β hβ using h.cond.step
    choose! J hJ using fun x (hx : x ∈ steps E q v t i) ↦ hx.2.2
    refine (hg.merge (F := steps E q v t i) (fun z hz ↦ hz.2.2) (fun x ↦ {y | y.Nonempty ∧
      ∃ j, Settled E q v (t ∪ x) j ∧ (∀ a ∈ y, v j ≤ a) ∧ t ∪ x ∪ y ∈ q.S})
      (fun x ↦ max (β (t ∪ x)) (v (J x))) fun x hx z hz hge ↦ ?_).mono ?_
    · obtain ⟨y, hy, h0, -, hyS⟩ := hβ _ (hJ x hx).1 z hz.1 fun a ha ↦
        (le_max_left _ _).trans (hge a ha)
      exact ⟨y, ⟨h0, _, hJ x hx, fun a ha ↦ (le_max_right _ _).trans (hge a (hy ha)), hyS⟩, hy⟩
    · rintro z ⟨⟨y, hy, hyz⟩, x, hx, y', hy', h1, h2, h3⟩
      exact ⟨⟨y, hy.1, hy.2, hyz⟩, x, hx, y', hy', h1, h2, h3⟩
  have hcond : FCond (merged E q v t i) t := by
    refine ⟨hgood, .inl rfl, fun u hu ↦ (h.cond.part ht htv).ext u (hS hu), ?_⟩
    rintro u (rfl | ⟨hu, x, hx, j, hs, hne, hul⟩)
    · refine ⟨0, fun z ⟨_, x, hx, y, ⟨hy0, j, hs, hyj, hyS⟩, hxz, hyz, hxy⟩ _ ↦ ?_⟩
      refine ⟨x ∪ y, Finset.union_subset hxz hyz, hx.1.mono Finset.subset_union_left,
        fun a ha b hb ↦ ?_, .inr ⟨by rwa [← Finset.union_assoc], x, hx, j, hs, ?_, ?_⟩⟩
      · rcases Finset.mem_union.mp hb with hb | hb
        · exact hbelow hx a ha b hb
        · obtain ⟨c, hc⟩ := hx.1
          exact (hbelow hx a ha c hc).trans (hxy c hc b hb)
      · rw [← Finset.union_assoc]
        intro he
        obtain ⟨b, hb⟩ := hy0
        exact absurd (hs.2.1 b (he ▸ Finset.mem_union_right _ hb)) (not_lt.mpr (hyj b hb))
      · rw [← Finset.union_assoc, low_union hyj, low_eq hs.2.1]
    · obtain ⟨b, hb⟩ := h.cond.step u hu
      refine ⟨max b (v j), fun z ⟨⟨y, hy, _, hyz⟩, _⟩ hge ↦ ?_⟩
      obtain ⟨x', hx', h0, hux, hS⟩ := hb y hy fun a ha ↦ (le_max_left _ _).trans (hge a (hyz ha))
      have hl : low (v j) (u ∪ x') = t ∪ x := by
        rw [low_union fun a ha ↦ (le_max_right _ _).trans (hge a (hyz (hx' ha))), hul]
      refine ⟨x', hx'.trans hyz, h0, hux, .inr ⟨hS, x, hx, j, hs, fun he ↦ hne ?_, hl⟩⟩
      rw [← hul]
      refine (low_eq fun a ha ↦ hs.2.1 a ?_).symm
      exact he ▸ Finset.mem_union_left _ ha
  refine ⟨hcond, hle, fun u hu hut ↦ ?_⟩
  obtain ⟨huq, x, hx, j, hs, hne, hul⟩ := hu.resolve_left hut
  obtain ⟨a, ha, haj⟩ := exists_ge_of_ne (w := v j) (u := u) (hul ▸ hne.symm)
  refine h.open_left _ _ u (hs.2.2 u ⟨huq, hul⟩ hne) (h.real_above _ _ (h.real_merged t i))
    (hcond.above hu) ?_
  refine ⟨⟨0, ?_⟩, fun w hw ↦ ⟨⟨(hS hw.1).1, by rw [low_of_ext hw.2 ha haj, hul]⟩, hw.2⟩⟩
  rintro z ⟨⟨⟨y, hy, -, hyz⟩, -⟩, huz⟩ -
  exact ⟨y, ⟨⟨hy, fun b hb ↦ haj.trans (huz a ha b (hyz hb)).le⟩, huz.mono hyz⟩, hyz⟩

/-- The steps from an unsettled node to settled nodes do not meet a good set. -/
theorem not_good (ht : t ∈ unsettled E q v) :
    ¬ Good {z ∈ q.Z | ∃ x ⊆ z, x.Nonempty ∧ Below t x ∧ ∃ j, Settled E q v (t ∪ x) j} := by
  intro hg
  obtain ⟨n, hn⟩ := exists_bound t
  have htv : ∀ a ∈ t, a < v n := fun a ha ↦ (hn a ha).trans_le h.mono.le_apply
  obtain ⟨h1, h2, h3⟩ := h.merged_spec (i := n) ht.1 htv ((hg.tail (v n)).mono
    fun z ⟨⟨hz, x, hx, h0, _, hs⟩, hge⟩ ↦ ⟨hz, hge, x, ⟨h0, fun a ha ↦ hge a (hx ha), hs⟩, hx⟩)
  rcases h.decided n t ht.1 htv with hd | hd
  · exact ht.2 t ht.1 (.refl t) n ⟨ht.1, htv, hd⟩
  · exact (hd _ (h.real_merged t n) h1 h2).1 h3

/-- The families which avoid settled nodes are good. -/
theorem good_avoid (n : ℕ) : Good (avoid E q v n) := by
  classical
  have key (T : Finset (Finset ℕ)) (hT : ∀ t ∈ T, t ∈ unsettled E q v) :
      Good {z ∈ q.Z | ∀ t ∈ T, ¬ ∃ x ⊆ z, x.Nonempty ∧ Below t x ∧
        ∃ j, Settled E q v (t ∪ x) j} := by
    induction T using Finset.induction_on with
    | empty => exact h.cond.good.mono fun z hz ↦ ⟨hz, by simp⟩
    | insert t T _ ih =>
      have h1 := ih fun t ht ↦ hT t (Finset.mem_insert_of_mem ht)
      refine (h1.diff (F := {z | ∃ x ⊆ z, x.Nonempty ∧ Below t x ∧
        ∃ j, Settled E q v (t ∪ x) j}) fun hg ↦ ?_).mono fun z ⟨⟨hz, h2⟩, h3⟩ ↦ ⟨hz, ?_⟩
      · exact h.not_good (hT t (Finset.mem_insert_self _ _)) (hg.mono fun z hz ↦ ⟨hz.1.1, hz.2⟩)
      · exact fun s hs ↦ (Finset.mem_insert.mp hs).elim (fun he ↦ he ▸ h3) (h2 s)
  refine (key ((Finset.range n).powerset.filter (· ∈ unsettled E q v)) fun t ht ↦
    (Finset.mem_filter.mp ht).2).mono fun z ⟨hz, hz'⟩ ↦ ⟨hz, fun t ht htn x hx h0 htx j hs ↦ ?_⟩
  exact hz' t (Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr fun a ha ↦
    Finset.mem_range.mpr (htn a ha), ht⟩) ⟨x, hx, h0, htx, j, hs⟩

/-- If the stem is not settled, then the nodes without settled initial segments give a
condition. -/
theorem pruned_spec (ho : ∀ j, ¬ Settled E q v o j) :
    FCond (pruned E q v) o ∧ FLe (pruned E q v) q := by
  have hanti : Antitone (avoid E q v) := fun m n hmn z hz ↦
    ⟨hz.1, fun t ht htm ↦ hz.2 t ht fun a ha ↦ (htm a ha).trans_le hmn⟩
  refine ⟨⟨good_pseudo h.good_avoid, ⟨h.cond.stem, fun s hs hso ↦ ?_⟩, fun u hu ↦
    h.cond.ext u hu.1, fun t ht ↦ ?_⟩, ⟨⟨0, fun z ⟨_, n, hz, _⟩ _ ↦ ⟨z, hz.1, subset_rfl⟩⟩,
      fun u hu ↦ hu.1⟩⟩
  · rw [hso.antisymm (h.cond.ext s hs)]
    exact ho
  · obtain ⟨n, hn⟩ := exists_bound t
    obtain ⟨b, hb⟩ := h.cond.step t ht.1
    obtain ⟨c, hc⟩ := pseudo_sub h.good_avoid hanti n
    refine ⟨max b c, fun z hz hge ↦ ?_⟩
    have hz := hc z hz fun a ha ↦ (le_max_right _ _).trans (hge a ha)
    obtain ⟨x, hx, h0, htx, hS⟩ := hb z hz.1 fun a ha ↦ (le_max_left _ _).trans (hge a ha)
    refine ⟨x, hx, h0, htx, hS, fun s hs hsx ↦ ?_⟩
    rcases hsx.linear htx.ext with hst | hts
    · exact ht.2 s hs hst
    · have hs' : s = t ∪ s \ t := (Finset.union_sdiff_of_subset hts.1).symm
      have hsub : s \ t ⊆ x := fun a ha ↦
        (Finset.mem_union.mp (hsx.1 (Finset.mem_sdiff.mp ha).1)).resolve_left
          (Finset.mem_sdiff.mp ha).2
      rcases (s \ t).eq_empty_or_nonempty with he | hne
      · rw [he, Finset.union_empty] at hs'
        exact ht.2 s hs (hs' ▸ .refl _)
      · rw [hs']
        exact hz.2 t ht hn _ (hsub.trans hx) hne (htx.mono hsub)

/-- **One step decides.** The condition `q` has an extension with the same stem for which `E`
contains all parts above other nodes, or one which has no extension in `E'`. -/
theorem dichotomy : ∃ C, R C ∧ FCond C o ∧ FLe C q ∧
    (AllIn E C o ∨ ∀ r t, R r → FCond r t → FLe r C → ¬ E' r) := by
  by_cases ho : ∃ j, Settled E q v o j
  · obtain ⟨j, hs⟩ := ho
    exact ⟨_, h.real_part _ _ _ h.real, h.cond.part hs.1 hs.2.1, part_fle _ _ _, .inl hs.2.2⟩
  push Not at ho
  obtain ⟨h1, h2⟩ := h.pruned_spec ho
  refine ⟨_, h.real_pruned, h1, h2, .inr fun r t hr hrt hle hE ↦ ?_⟩
  have ht := hle.sub hrt.stem
  obtain ⟨n, hn⟩ := exists_bound t
  have htv : ∀ a ∈ t, a < v n := fun a ha ↦ (hn a ha).trans_le h.mono.le_apply
  rcases h.decided n t ht.1 htv with hd | hd
  · exact ht.2 t ht.1 (.refl t) n ⟨ht.1, htv, hd⟩
  · have hc := hrt.part hrt.stem htv
    exact (hd _ (h.real_part _ _ _ hr) hc ((hle.trans h2).part t (v n))).2
      (h.open_right _ _ t hE (h.real_part _ _ _ hr) hc (part_fle _ _ _))

end Setting

end Dichotomy

end TopologyByExample.Forcing.FiniteNorm
