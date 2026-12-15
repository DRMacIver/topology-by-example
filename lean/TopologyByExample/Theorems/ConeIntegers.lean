/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Algebra.Order.Ring.Int
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Topology.Algebra.Monoid.Defs
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-!
# The cone topology on the integers

The *cone topology* on `ℤ` has as a basis the sets `j + 2 ^ m ℕ = {x | j ≤ x ∧ 2 ^ m ∣ x - j}`.
It is Hausdorff, addition is jointly continuous, `2 ^ n → 0`, and every compact set is bounded
below. We record the facts about its compact sets (`ConeIntegers.IsConeCompact`): they are closed
under finite unions, intersections and translation, are bounded below, and include the sets
`{0} ∪ {2 ^ n | n ≥ N}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Pointwise

namespace TopologyByExample.ConeIntegers

/-- The integers with the cone topology. -/
def ConeInt : Type := ℤ

namespace ConeInt

instance : AddCommGroup ConeInt := inferInstanceAs (AddCommGroup ℤ)

/-- The basic open set `j + 2 ^ m ℕ`. -/
def cone (j : ℤ) (m : ℕ) : Set ℤ := {x | j ≤ x ∧ (2 : ℤ) ^ m ∣ x - j}

instance : TopologicalSpace ConeInt :=
  TopologicalSpace.generateFrom (range fun p : ℤ × ℕ ↦ cone p.1 p.2)

theorem mem_cone_self (j : ℤ) (m : ℕ) : j ∈ cone j m := ⟨le_rfl, by simp⟩

theorem isOpen_cone (j : ℤ) (m : ℕ) : IsOpen (X := ConeInt) (cone j m) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨(j, m), rfl⟩

theorem cone_subset {j x : ℤ} {m : ℕ} (hx : x ∈ cone j m) : cone x m ⊆ cone j m := by
  rintro y ⟨hy, hd⟩
  refine ⟨hx.1.trans hy, ?_⟩
  have := dvd_add hd hx.2
  simpa using this

theorem cone_antitone (j : ℤ) : Antitone (cone j) := by
  intro m n hmn x ⟨hx, hd⟩
  exact ⟨hx, (pow_dvd_pow 2 hmn).trans hd⟩

theorem nhds_eq (x : ConeInt) : 𝓝 x = ⨅ m : ℕ, 𝓟 (cone x m) := by
  refine le_antisymm (le_iInf fun m ↦ le_principal_iff.2 ((isOpen_cone x m).mem_nhds
    (mem_cone_self x m))) ?_
  rw [TopologicalSpace.nhds_generateFrom]
  refine le_iInf₂ fun s ⟨hxs, hs⟩ ↦ ?_
  obtain ⟨⟨j, m⟩, rfl⟩ := hs
  exact iInf_le_of_le m (principal_mono.2 (cone_subset hxs))

theorem nhds_basis (x : ConeInt) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (cone x) := by
  rw [nhds_eq]
  exact hasBasis_iInf_principal (cone_antitone x).directed_ge

instance : T2Space ConeInt := by
  refine ⟨fun (x : ℤ) (y : ℤ) hxy ↦ ?_⟩
  let m := (x - y).natAbs
  refine ⟨cone x m, cone y m, isOpen_cone x m, isOpen_cone y m, mem_cone_self x m,
    mem_cone_self y m, Set.disjoint_left.2 fun z hzx hzy ↦ ?_⟩
  have hd : (2 : ℤ) ^ m ∣ x - y := by
    have := dvd_sub hzy.2 hzx.2
    convert this using 1
    ring
  have hne : x - y ≠ 0 := sub_ne_zero.2 hxy
  have h1 : 2 ^ m ∣ m := by
    have := Int.natAbs_dvd_natAbs.2 hd
    simpa [m, Int.natAbs_pow] using this
  have h2 : 2 ^ m ≤ m := Nat.le_of_dvd (by omega) h1
  exact absurd h2 (not_le.2 (Nat.lt_two_pow_self))

theorem add_mem_cone {a b c d : ℤ} {m : ℕ} (h1 : c ∈ cone a m) (h2 : d ∈ cone b m) :
    c + d ∈ cone (a + b) m := by
  refine ⟨add_le_add h1.1 h2.1, ?_⟩
  have := dvd_add h1.2 h2.2
  convert this using 1
  ring

instance : ContinuousAdd ConeInt := by
  refine ⟨continuous_iff_continuousAt.2 fun p ↦ ?_⟩
  refine ((nhds_basis p.1).prod_nhds (nhds_basis p.2)).tendsto_iff (nhds_basis _) |>.2
    fun m _ ↦ ⟨(m, m), ⟨trivial, trivial⟩, fun q hq ↦ ?_⟩
  exact add_mem_cone hq.1 hq.2

theorem isOpen_Ici (c : ℤ) : IsOpen (X := ConeInt) (Ici c : Set ℤ) := by
  refine isOpen_iff_mem_nhds.2 fun (x : ℤ) (hx : c ≤ x) ↦ (nhds_basis x).mem_iff.2 ⟨0, trivial, ?_⟩
  exact fun (y : ℤ) (hy : y ∈ cone x 0) ↦ (show c ≤ y from le_trans hx hy.1)

end ConeInt

open ConeInt

/-- A set of integers is *cone-compact* if it is compact in the cone topology. -/
def IsConeCompact (L : Set ℤ) : Prop := IsCompact (X := ConeInt) L

/-- The smearing sets `Q N = {0} ∪ {2 ^ n : n ≥ N}`. -/
def Q (N : ℕ) : Set ℤ := insert 0 (range fun n : ℕ ↦ (2 : ℤ) ^ (n + N))

theorem zero_mem_Q (N : ℕ) : (0 : ℤ) ∈ Q N := mem_insert _ _

theorem two_pow_mem_Q {N n : ℕ} (h : N ≤ n) : (2 : ℤ) ^ n ∈ Q N :=
  mem_insert_of_mem _ ⟨n - N, by simp only [Nat.sub_add_cancel h]⟩

theorem Q_antitone : Antitone Q := by
  intro M N hMN x hx
  rcases hx with rfl | ⟨n, rfl⟩
  · exact zero_mem_Q M
  · exact two_pow_mem_Q (by omega)

theorem isConeCompact_empty : IsConeCompact ∅ := isCompact_empty

theorem isConeCompact_singleton (l : ℤ) : IsConeCompact {l} := isCompact_singleton (X := ConeInt)

theorem IsConeCompact.union {L M : Set ℤ} (hL : IsConeCompact L) (hM : IsConeCompact M) :
    IsConeCompact (L ∪ M) :=
  IsCompact.union (X := ConeInt) hL hM

theorem isConeCompact_biUnion {ι : Type*} {s : Set ι} (hs : s.Finite) {L : ι → Set ℤ}
    (hL : ∀ i ∈ s, IsConeCompact (L i)) : IsConeCompact (⋃ i ∈ s, L i) :=
  hs.isCompact_biUnion (X := ConeInt) hL

theorem IsConeCompact.isClosed {L : Set ℤ} (hL : IsConeCompact L) : IsClosed (X := ConeInt) L :=
  IsCompact.isClosed (X := ConeInt) hL

theorem IsConeCompact.diff {L U : Set ℤ} (hL : IsConeCompact L) (hU : IsOpen (X := ConeInt) U) :
    IsConeCompact (L \ U) :=
  IsCompact.diff (X := ConeInt) hL hU

theorem IsConeCompact.inter {L M : Set ℤ} (hL : IsConeCompact L) (hM : IsConeCompact M) :
    IsConeCompact (L ∩ M) :=
  IsCompact.inter (X := ConeInt) hL hM

/-- The translate `{l | l - c ∈ L}` of a cone-compact set is cone-compact. -/
theorem IsConeCompact.translate {L : Set ℤ} (hL : IsConeCompact L) (c : ℤ) :
    IsConeCompact {l | l - c ∈ L} := by
  have h : {l : ℤ | l - c ∈ L} = (fun x : ℤ ↦ x + c) '' L := by
    ext l
    refine ⟨fun hl ↦ ⟨l - c, hl, by ring⟩, ?_⟩
    rintro ⟨x, hx, rfl⟩
    simpa using hx
  rw [IsConeCompact, h]
  exact IsCompact.image (X := ConeInt) (Y := ConeInt) hL
    (continuous_add_const (show ConeInt from c))

theorem isConeCompact_Q (N : ℕ) : IsConeCompact (Q N) := by
  refine Tendsto.isCompact_insert_range (X := ConeInt) ?_
  refine (nhds_basis (0 : ℤ)).tendsto_right_iff.2 fun m _ ↦ ?_
  filter_upwards [eventually_ge_atTop m] with n hn
  change (0 : ℤ) ≤ 2 ^ (n + N) ∧ (2 : ℤ) ^ m ∣ 2 ^ (n + N) - 0
  refine ⟨by positivity, ?_⟩
  rw [sub_zero]
  exact pow_dvd_pow 2 (by omega)

theorem IsConeCompact.preimage_add {L : Set ℤ} (hL : IsConeCompact L) (c : ℤ) :
    IsConeCompact {l | c + l ∈ L} := by
  convert hL.translate (-c) using 2
  simp [add_comm]

theorem IsConeCompact.add_Q {L : Set ℤ} (hL : IsConeCompact L) (N : ℕ) : IsConeCompact (L + Q N) :=
  IsCompact.add (N := ConeInt) hL (isConeCompact_Q N)

/-- Cone-compact sets are bounded below. -/
theorem IsConeCompact.exists_le {L : Set ℤ} (hL : IsConeCompact L) : ∃ b : ℤ, ∀ l ∈ L, b ≤ l := by
  obtain ⟨n, hn⟩ := IsCompact.elim_directed_cover (X := ConeInt) hL
    (fun n : ℕ ↦ (Ici (-(n : ℤ)) : Set ℤ)) (fun n ↦ isOpen_Ici _)
    (fun (x : ℤ) _ ↦ mem_iUnion.2 ⟨x.natAbs, show -(x.natAbs : ℤ) ≤ x by omega⟩)
    (Monotone.directed_le fun m n h ↦ Ici_subset_Ici.2 (by simpa using h))
  exact ⟨-n, fun l hl ↦ hn hl⟩

theorem iInter_add_Q_subset {L : Set ℤ} (hL : IsConeCompact L) : (⋂ N, L + Q N) ⊆ L := by
  intro x hx
  obtain ⟨b, hb⟩ := hL.exists_le
  let N := (x - b).toNat
  obtain ⟨l, hl, q, hq, hlq⟩ := mem_iInter.1 hx N
  rcases hq with rfl | ⟨n, rfl⟩
  · simpa [← hlq] using hl
  · have h1 : ((N : ℕ) : ℤ) < 2 ^ N := by exact_mod_cast Nat.lt_two_pow_self
    have h2 : (2 : ℤ) ^ N ≤ 2 ^ (n + N) := pow_le_pow_right₀ (by norm_num) (by omega)
    have h3 := hb l hl
    have h4 : x - b ≤ ((N : ℕ) : ℤ) := Int.self_le_toNat _
    have h5 : l + 2 ^ (n + N) = x := hlq
    omega

/-- Cone-compact sets have the finite intersection property. -/
theorem isConeCompact_inter_iInter_nonempty {ι : Type*} {L₀ : Set ℤ}
    (h₀ : IsConeCompact L₀) (L : ι → Set ℤ)
    (hL : ∀ i, IsConeCompact (L i)) (h : ∀ u : Finset ι, (L₀ ∩ ⋂ i ∈ u, L i).Nonempty) :
    (L₀ ∩ ⋂ i, L i).Nonempty :=
  IsCompact.inter_iInter_nonempty (X := ConeInt) h₀ L (fun i ↦ (hL i).isClosed) h

/-- Two distinct integers have disjoint cone-open neighbourhoods. -/
theorem exists_open_separation {p q : ℤ} (h : p ≠ q) :
    ∃ U V : Set ℤ, IsOpen (X := ConeInt) U ∧ IsOpen (X := ConeInt) V ∧ p ∈ U ∧ q ∈ V ∧
      Disjoint U V :=
  t2_separation (X := ConeInt) h

end TopologyByExample.ConeIntegers
