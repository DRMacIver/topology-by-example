/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.Spine
import Mathlib.Tactic.Linarith

/-!
# From a bank to a terminal puncture

Use the order of the labels to reach a prescribed arm on the boundary of a bank.
Choose open endpoint neighborhoods in the separate complementary domains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Following a bank to an exterior arm

Follow a path towards the anchor and retain the prescribed bank at the first
point of the finite tree encountered. The first zero of the bank vector then
selects an exterior arm where the same bank occurs.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} {A : Arms (Option ι)} {F : Finset ι} {b c : ι → ℝ}

theorem first_contact {a : I → ℂ} (ha : Continuous a) (hs : range a ⊆ A.base)
    (h : a 0 ∈ A.compatible F b) (hb : A.Label b) (he : a 1 ∈ A.cuts F) :
    ∃ t, a t ∈ A.spine F ∧ a t ∈ A.compatible F b := by
  obtain ⟨t, ht, hle⟩ :=
    ((A.cuts_compact F).isClosed.preimage ha).isCompact.exists_isLeast ⟨1, he⟩
  refine ⟨t, ⟨hs (mem_range_self _), ht⟩, ?_⟩
  have step {i j : Option ι} (hij : i ≠ j) (hle' : range (A.cut i j) ⊆ A.cuts F)
      {k : ℝ} (h₀ : A.Matches (a 0) i j k) : A.Matches (a t) i j k := by
    intro hn
    apply Matches.propagate_gen hij (hs.trans A.base_core) h₀
    apply (joined_interval ha 0 t).mono
    rw [uIcc_of_le (show 0 ≤ t from t.property.1)]
    rintro _ ⟨s, hs', rfl⟩
    refine ⟨mem_range_self _, fun h' ↦ hn ?_⟩
    rwa [le_antisymm (hle (hle' h')) hs'.2]
  have e := tests_of_compatible h
  refine Tests.compatible ?_ (A.base_core (hs (mem_range_self _))) hb
  exact ⟨fun _ hi ↦ step anchor_ne (A.trace_cuts hi) (e.single _ hi),
    fun _ hi _ hj hij ↦ step ((Option.some_injective _).ne hij.symm)
      (A.bridge_cuts hi hj hij) (e.pair _ hi _ hj hij)⟩

/-- The coordinate chosen at a bank. Its bit is zero and becomes one for
every strictly larger finite pattern. The anchor represents the final gap. -/
def Terminal (A : Arms (Option ι)) (F : Finset ι) (b : ι → ℝ) : Option ι → Prop
  | none => ∀ i ∈ F, b i = 1
  | some i => i ∈ F ∧ b i = 0 ∧ ∀ j ∈ F, b j = 0 → ∀ c, A.Label c → c j ≤ c i

theorem Label.terminal (hb : A.Label b) (F : Finset ι) : ∃ i, A.Terminal F b i := by
  let J := {i // i ∈ F ∧ b i = 0}
  by_cases hj : Nonempty J
  · let R := fun i j : J ↦ ∀ c, A.Label c → c i.val ≤ c j.val
    have ht (i j : J) : R i j ∨ R j i := by
      by_cases h : R i j
      · exact .inl h
      unfold R at h
      push Not at h
      obtain ⟨d, hd, he⟩ := h
      obtain ⟨ed, ed'⟩ := (hd.bit _).lt (hd.bit _) he
      exact .inr fun _ hc ↦ hd.forced hc ed' ed
    obtain ⟨i, hi⟩ := finite_select ht hj F
      (P := fun j i ↦ b j = 0 → ∀ c, A.Label c → c j ≤ c i.val)
      (fun _ _ _ h h' he _ hc ↦ (h' he _ hc).trans (h _ hc))
      (fun j hj ↦ by
        by_cases he : b j = 0
        · exact ⟨⟨j, hj, he⟩, fun _ _ _ ↦ le_rfl⟩
        exact ⟨Classical.choice ‹Nonempty J›, fun h ↦ (he h).elim⟩)
    exact ⟨some i.val, i.property.1, i.property.2, hi⟩
  exact ⟨none, fun j h ↦ (hb.bit j).resolve_left fun he ↦ hj ⟨⟨j, h, he⟩⟩⟩

theorem mid_cell (A : Arms (Option ι)) (i : Option ι) : A.mid i ∈ A.cell i :=
  A.arm_cell (A.mid_arm i) (A.mid_out i)

theorem Terminal.cuts {i : Option ι} (h : A.Terminal F b i) (hne : F.Nonempty) :
    A.mid i ∈ A.cuts F := by
  cases i with
  | none =>
    obtain ⟨j, hj⟩ := hne
    exact A.trace_cuts hj (A.left_arm anchor_ne (A.mid_arm _))
  | some i => exact A.trace_cuts h.1 (A.right_arm anchor_ne (A.mid_arm _))

theorem Terminal.compatible {i : Option ι} (h : A.Terminal F b i) (hb : A.Label b) :
    A.mid i ∈ A.compatible F b := by
  have hx := A.mid_core i
  cases i with
  | none =>
    apply compatible_of_pairs hx
    intro j hj k hk
    obtain ⟨c, hc, ec⟩ := arrival_single hx
      (A.left_arm (i := none) (j := some j) anchor_ne (A.mid_arm _)) (show isBit 1 from .inr rfl)
    exact ⟨c, hc, (h _ hj).le.trans ec.ge, (hc.bit hx _).bounds.2.trans (h _ hk).ge⟩
  | some i =>
    have hm : A.mid (some i) ∈ A.trace i := A.right_arm anchor_ne (A.mid_arm _)
    obtain ⟨c, hc, ec⟩ := arrival_single hx hm (show isBit 0 from .inl rfl)
    obtain ⟨d, hd, ed⟩ := arrival_single hx hm (show isBit 1 from .inr rfl)
    refine ⟨hx, c, hc, fun j hj ↦ ?_⟩
    rcases hb.bit j with e | e
    · exact le_antisymm ((h.2.2 _ hj e _ (hc.label hx)).trans (ec.le.trans e.ge))
        (e.le.trans (hc.bit hx _).bounds.1)
    have hn : A.mid (some i) ∉ A.trace j := by
      intro ht
      have hij : i = j := Option.some.inj
        ((A.cut_cell anchor_ne ht (A.mid_cell _)).resolve_left (Option.some_ne_none _))
      exact zero_ne_one (h.2.1.symm.trans ((congrArg b hij).trans e))
    have eq := ((hc.matches j) hn).symm.trans (hd.matches j hn)
    have hle := hb.le_of_lt (hd.label hx) (i := i) (by rw [h.2.1, ed]; norm_num)
    exact eq.trans (le_antisymm ((hd.bit hx j).bounds.2.trans e.ge) (hle j))

/-- Strict order seen on a finite set. For labels one witnessing coordinate
suffices by the chain property. -/
def Before (F : Finset ι) (b c : ι → ℝ) : Prop := ∃ i ∈ F, b i < c i

theorem Before.nonempty (h : Before F b c) : F.Nonempty := by
  obtain ⟨i, hi, -⟩ := h
  exact ⟨i, hi⟩

theorem Before.mono {G : Finset ι} (h : Before F b c) (hs : F ⊆ G) : Before G b c := by
  obtain ⟨i, hi, he⟩ := h
  exact ⟨i, hs hi, he⟩

theorem Before.le (h : Before F b c) (hb : A.Label b) (hc : A.Label c) : b ≤ c := by
  obtain ⟨i, -, he⟩ := h
  exact hb.le_of_lt hc he

theorem Before.trans {d : ι → ℝ} (h : Before F b c) (h' : Before F c d)
    (hc : A.Label c) (hd : A.Label d) : Before F b d := by
  obtain ⟨i, hi, he⟩ := h
  exact ⟨i, hi, he.trans_le (h'.le hc hd i)⟩

theorem Terminal.before {k : Option ι} (h : A.Terminal F b k)
    (hb : A.Label b) (hc : A.Label c) (he : Before F b c) :
    ∃ i, k = some i ∧ i ∈ F ∧ b i = 0 ∧ c i = 1 := by
  obtain ⟨j, hj, he⟩ := he
  obtain ⟨e, e'⟩ := (hb.bit _).lt (hc.bit _) he
  cases k with
  | none => exact (zero_ne_one (e.symm.trans (h _ hj))).elim
  | some i =>
    exact ⟨i, rfl, h.1, h.2.1, le_antisymm (hc.bit i).bounds.2
      (e'.ge.trans (h.2.2 _ hj e c hc))⟩

theorem Terminal.ne {k l : Option ι} (h : A.Terminal F b k) (h' : A.Terminal F c l)
    (hb : A.Label b) (hc : A.Label c) (he : Before F b c) : k ≠ l := by
  obtain ⟨i, rfl, _, _, hi⟩ := h.before hb hc he
  rintro rfl
  exact zero_ne_one (h'.2.1.symm.trans hi)

/-- A bank can be followed in the truncated finite tree to the corresponding
midpoint, without visiting any other exterior arm. -/
theorem Terminal.join {i : Option ι} (h : A.Terminal F b i)
    (hb : A.Label b) (hne : F.Nonempty) {x : ℂ} (hx : x ∈ A.spine F)
    (hc : x ∈ A.compatible F b) :
    JoinedIn (((A.core ∩ (A.base ∪ A.arm i)) ∩ A.cuts F) ∩ A.compatible F b)
      x (A.mid i) := by
  have hs := inter_subset_left (t := A.base ∪ A.arm i) (s := A.core)
  have h₁ := A.tree.path.union (A.arm_tree i).path ⟨_, A.start i, mem_range_self _⟩
  have hx' : x ∈ A.core ∩ (A.base ∪ A.arm i) := ⟨A.base_core hx.1, .inl hx.1⟩
  have hm' : A.mid i ∈ A.core ∩ (A.base ∪ A.arm i) :=
    ⟨A.mid_core _, .inr (A.mid_arm _)⟩
  have h₂ := A.carrier_tree.meet A.core_carrier (union_subset A.base_carrier (A.arm_le i))
    A.core_path h₁ ⟨x, hx'⟩
  have h₃ := A.carrier_tree.meet (hs.trans A.core_carrier) (A.cuts_le F)
    h₂ (A.cuts_path F) ⟨x, hx', hx.2⟩
  exact compatible_join hb (inter_subset_left.trans hs)
    (h₃.joinedIn _ ⟨hx', hx.2⟩ _ ⟨hm', h.cuts hne⟩) hc (h.compatible hb)

end Arms

end

/-! ## Endpoint neighborhoods of exterior arms

The outer half of each exterior arm lies in a path-connected open neighborhood
whose closure misses the base and every other arm. These neighborhoods can be
used to extend paths to the tips.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

theorem exists_region (i : Option ι) :
    ∃ V : Set ℂ, IsOpen V ∧ IsPathConnected V ∧ A.tip i ∈ V ∧ A.mid i ∈ V ∧
      closure V ⊆ A.cell i := by
  let T := A.a i '' uIcc half 1
  have hc : IsCompact T := isCompact_uIcc.image (A.cont i)
  have hs : T ⊆ A.cell i := by
    rw [show T = A.a i '' Icc half 1 by rw [← uIcc_of_le half_lt.le]]
    rintro _ ⟨s, hs, rfl⟩
    exact A.arm_cell (mem_range_self _) (A.outside i s (half_pos.trans_le hs.1))
  obtain ⟨U, ho, hu, hcl⟩ := normal_exists_closure_subset hc.isClosed (A.cell_open i) hs
  have hj : JoinedIn U (A.tip i) (A.mid i) :=
    ((joined_interval (A.cont i) half 1).mono hu).symm
  exact ⟨pathComponentIn U (A.tip i), ho.pathComponentIn _,
    isPathConnected_pathComponentIn hj.source_mem, JoinedIn.refl hj.source_mem, hj,
    (closure_mono pathComponentIn_subset).trans hcl⟩

/-- An open path-connected region reaching from the midpoint to the tip. -/
def region (i : Option ι) := (A.exists_region i).choose

theorem region_open (i : Option ι) : IsOpen (A.region i) :=
  (A.exists_region i).choose_spec.1

theorem region_path (i : Option ι) : IsPathConnected (A.region i) :=
  (A.exists_region i).choose_spec.2.1

theorem tip_region (i : Option ι) : A.tip i ∈ A.region i :=
  (A.exists_region i).choose_spec.2.2.1

theorem mid_region (i : Option ι) : A.mid i ∈ A.region i :=
  (A.exists_region i).choose_spec.2.2.2.1

theorem closure_region (i : Option ι) : closure (A.region i) ⊆ A.cell i :=
  (A.exists_region i).choose_spec.2.2.2.2

theorem region_cell (i : Option ι) : A.region i ⊆ A.cell i :=
  subset_closure.trans (A.closure_region i)

variable {i j k : Option ι} {x : ℂ}

theorem disjoint_region (h : i ≠ j) : Disjoint (A.region i) (A.region j) :=
  disjoint_left.mpr fun _ hx hy ↦ h (A.cell_unique (A.region_cell _ hx) (A.region_cell _ hy))

theorem region_misses (h : i ≠ j) (hx : x ∈ A.base ∪ A.arm i) : x ∉ closure (A.region j) := by
  intro hj
  have hc := A.closure_region _ hj
  exact h (A.cell_unique (A.arm_cell (hx.resolve_left (A.cell_out hc)) (A.cell_out hc)) hc)

/-- Avoid a specified pair of endpoint regions. -/
def away (i j : Option ι) : Set ℂ := (closure (A.region i) ∪ closure (A.region j))ᶜ

theorem away_open (i j : Option ι) : IsOpen (A.away i j) :=
  (isClosed_closure.union isClosed_closure).isOpen_compl

theorem base_away (i j : Option ι) : A.base ⊆ A.away i j := by
  rintro x hx (h | h) <;> exact A.cell_out (A.closure_region _ h) hx

theorem arm_away (hi : k ≠ i) (hj : k ≠ j) : A.base ∪ A.arm k ⊆ A.away i j :=
  fun _ hx h ↦ h.elim (A.region_misses hi hx) (A.region_misses hj hx)

theorem region_not_away (hx : x ∈ A.region i ∪ A.region j) : x ∉ A.away i j :=
  fun h ↦ h (union_subset_union subset_closure subset_closure hx)

end Arms

end

end TopologyByExample.PlaneFixed
