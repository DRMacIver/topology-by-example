/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Translation-invariant topologies on abelian groups given by neighbourhoods of zero

A family `U i` of subsets of an additive abelian group `A`, each containing zero, directed
downwards and such that every point `p` of `U i` has some `p + U j` inside `U i`, is a base at zero
of a unique translation-invariant topology. We record the criteria used by several examples:
joint continuity of addition, continuity of negation, separation, clopen basic sets and first
countability. Statements about multiplicative groups follow for `Multiplicative A`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ZeroNhds

/-- A system of basic open neighbourhoods of zero for a translation-invariant topology. -/
structure System (A ι : Type*) [AddCommGroup A] where
  /-- The basic neighbourhoods. -/
  U : ι → Set A
  /-- There is at least one basic neighbourhood. -/
  ne : Nonempty ι
  /-- Zero belongs to every basic neighbourhood. -/
  zero_mem : ∀ i, 0 ∈ U i
  /-- The family is directed. -/
  dir : ∀ i j, ∃ k, U k ⊆ U i ∩ U j
  /-- Basic neighbourhoods contain a translate of a basic set at each of their points. -/
  opn : ∀ i, ∀ p ∈ U i, ∃ j, ∀ u ∈ U j, p + u ∈ U i

namespace System

variable {A ι : Type*} [AddCommGroup A] (S : System A ι)

/-- The translation-invariant topology with the given base at zero. -/
@[expose, reducible] def top : TopologicalSpace A where
  IsOpen s := ∀ a ∈ s, ∃ i, ∀ u ∈ S.U i, a + u ∈ s
  isOpen_univ _ _ := ⟨S.ne.some, fun _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht a ha := by
    obtain ⟨i, hi⟩ := hs a ha.1
    obtain ⟨j, hj⟩ := ht a ha.2
    obtain ⟨k, hk⟩ := S.dir i j
    exact ⟨k, fun u hu ↦ ⟨hi u (hk hu).1, hj u (hk hu).2⟩⟩
  isOpen_sUnion s hs a := by
    rintro ⟨t, ht, ha⟩
    obtain ⟨i, hi⟩ := hs t ht a ha
    exact ⟨i, fun u hu ↦ ⟨t, ht, hi u hu⟩⟩

theorem isOpen_iff {s : Set A} : IsOpen[S.top] s ↔ ∀ a ∈ s, ∃ i, ∀ u ∈ S.U i, a + u ∈ s :=
  Iff.rfl

/-- Translates of basic neighbourhoods are open. -/
theorem isOpen_translate (a : A) (i : ι) : IsOpen[S.top] {x | x - a ∈ S.U i} := by
  intro x hx
  obtain ⟨j, hj⟩ := S.opn i _ hx
  exact ⟨j, fun u hu ↦ by
    have := hj u hu
    change x + u - a ∈ S.U i
    rwa [show x + u - a = x - a + u by abel]⟩

theorem isOpen_U (i : ι) : IsOpen[S.top] (S.U i) := S.opn i

/-- Neighbourhoods in the topology of the system. -/
theorem mem_nhds_iff {s : Set A} {a : A} :
    s ∈ @nhds A S.top a ↔ ∃ i, ∀ u ∈ S.U i, a + u ∈ s := by
  let := S.top
  constructor
  · intro h
    obtain ⟨t, hts, ht, ha⟩ := _root_.mem_nhds_iff.1 h
    obtain ⟨i, hi⟩ := ht a ha
    exact ⟨i, fun u hu ↦ hts (hi u hu)⟩
  · rintro ⟨i, hi⟩
    refine _root_.mem_nhds_iff.2 ⟨{x | x - a ∈ S.U i}, fun x hx ↦ ?_, S.isOpen_translate a i, ?_⟩
    · have := hi _ hx
      rwa [show a + (x - a) = x by abel] at this
    · change a - a ∈ S.U i
      rw [sub_self]
      exact S.zero_mem i

/-- Convergence in the topology of the system. -/
theorem tendsto_iff {β : Type*} {f : β → A} {l : Filter β} {a : A} :
    Tendsto f l (@nhds A S.top a) ↔ ∀ i, ∀ᶠ x in l, f x - a ∈ S.U i := by
  let := S.top
  constructor
  · intro h i
    exact h ((S.isOpen_translate a i).mem_nhds (by simpa using S.zero_mem i))
  · intro h s hs
    obtain ⟨i, hi⟩ := S.mem_nhds_iff.1 hs
    refine mem_map.2 ((h i).mono fun x hx ↦ ?_)
    have := hi _ hx
    rwa [show a + (f x - a) = f x by abel] at this

/-- Points of closures in the topology of the system. -/
theorem mem_closure_iff {s : Set A} {a : A} :
    a ∈ @closure A S.top s ↔ ∀ i, ∃ u ∈ S.U i, a + u ∈ s := by
  let := S.top
  rw [mem_closure_iff_nhds]
  constructor
  · intro h i
    obtain ⟨x, hx, hs⟩ := h {x | x - a ∈ S.U i} (S.mem_nhds_iff.2 ⟨i, fun u hu ↦ by
      change a + u - a ∈ S.U i
      rwa [show a + u - a = u by abel]⟩)
    exact ⟨x - a, hx, by rwa [show a + (x - a) = x by abel]⟩
  · intro h t ht
    obtain ⟨i, hi⟩ := S.mem_nhds_iff.1 ht
    obtain ⟨u, hu, hs⟩ := h i
    exact ⟨a + u, hi u hu, hs⟩

/-- Translations are continuous. -/
theorem continuous_translate (g : A) : @Continuous A A S.top S.top (fun x ↦ g + x) := by
  let := S.top
  refine continuous_def.2 fun s hs x hx ↦ ?_
  obtain ⟨i, hi⟩ := hs _ hx
  exact ⟨i, fun u hu ↦ by
    have := hi u hu
    change g + (x + u) ∈ s
    rwa [← add_assoc]⟩

/-- Addition is jointly continuous when every basic set contains a sum of two basic sets. -/
theorem continuous_add (h : ∀ i, ∃ j, ∀ u ∈ S.U j, ∀ v ∈ S.U j, u + v ∈ S.U i) :
    letI := S.top
    Continuous fun p : A × A ↦ p.1 + p.2 := by
  let := S.top
  refine continuous_iff_continuousAt.2 fun p s hs ↦ ?_
  obtain ⟨i, hi⟩ := S.mem_nhds_iff.1 hs
  obtain ⟨j, hj⟩ := h i
  rw [nhds_prod_eq]
  refine mem_prod_iff.2 ⟨{x | x - p.1 ∈ S.U j}, ?_, {x | x - p.2 ∈ S.U j}, ?_, ?_⟩
  · exact (S.isOpen_translate _ _).mem_nhds (by simpa using S.zero_mem j)
  · exact (S.isOpen_translate _ _).mem_nhds (by simpa using S.zero_mem j)
  · rintro ⟨x, y⟩ ⟨hx, hy⟩
    have := hi _ (hj _ hx _ hy)
    change x + y ∈ s
    rwa [show p.1 + p.2 + (x - p.1 + (y - p.2)) = x + y by abel] at this

/-- Negation is continuous when every basic set contains the negative of a basic set. -/
theorem continuous_neg (h : ∀ i, ∃ j, ∀ u ∈ S.U j, -u ∈ S.U i) :
    @Continuous A A S.top S.top (fun x ↦ -x) := by
  let := S.top
  refine continuous_def.2 fun s hs x hx ↦ ?_
  obtain ⟨i, hi⟩ := hs _ hx
  obtain ⟨j, hj⟩ := h i
  exact ⟨j, fun u hu ↦ by
    have := hi _ (hj u hu)
    change -(x + u) ∈ s
    rwa [neg_add]⟩

/-- Addition is not jointly continuous if some basic set contains no sum of two basic sets. -/
theorem exists_add_mem (h : letI := S.top; Continuous fun p : A × A ↦ p.1 + p.2) (i : ι) :
    ∃ j, ∀ u ∈ S.U j, ∀ v ∈ S.U j, u + v ∈ S.U i := by
  let := S.top
  have h0 : (fun p : A × A ↦ p.1 + p.2) ⁻¹' S.U i ∈ 𝓝 ((0, 0) : A × A) :=
    h.continuousAt.preimage_mem_nhds ((S.isOpen_U i).mem_nhds (by simpa using S.zero_mem i))
  rw [nhds_prod_eq] at h0
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.1 h0
  obtain ⟨a, ha⟩ := S.mem_nhds_iff.1 hs
  obtain ⟨b, hb⟩ := S.mem_nhds_iff.1 ht
  obtain ⟨k, hk⟩ := S.dir a b
  refine ⟨k, fun u hu v hv ↦ ?_⟩
  have h1 := ha u (hk hu).1
  have h2 := hb v (hk hv).2
  rw [zero_add] at h1 h2
  exact hst (mk_mem_prod h1 h2)

/-- The Hausdorff criterion. -/
theorem t2 (h : ∀ g : A, g ≠ 0 → ∃ i, ∀ u ∈ S.U i, ∀ v ∈ S.U i, g + u ≠ v) :
    @T2Space A S.top := by
  let := S.top
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨i, hi⟩ := h (x - y) (sub_ne_zero.2 hxy)
  refine ⟨_, _, S.isOpen_translate x i, S.isOpen_translate y i, ?_, ?_, ?_⟩
  · simpa using S.zero_mem i
  · simpa using S.zero_mem i
  · refine disjoint_left.2 fun z hx hy ↦ hi _ hx _ hy ?_
    abel

/-- Basic sets are clopen if their complements satisfy the openness condition. -/
theorem isClopen_translate {i : ι} (h : ∀ g ∉ S.U i, ∃ j, ∀ u ∈ S.U j, g + u ∉ S.U i) (a : A) :
    @IsClopen A S.top {x | x - a ∈ S.U i} := by
  let := S.top
  refine ⟨⟨?_⟩, S.isOpen_translate a i⟩
  intro x hx
  obtain ⟨j, hj⟩ := h (x - a) hx
  exact ⟨j, fun u hu ↦ by
    have := hj u hu
    change ¬ (x + u - a ∈ S.U i)
    rwa [show x + u - a = x - a + u by abel]⟩

/-- If basic sets are clopen and intersect in zero, the topology is Tychonoff. -/
theorem t35 (h : ∀ i, ∀ g ∉ S.U i, ∃ j, ∀ u ∈ S.U j, g + u ∉ S.U i)
    (h0 : ∀ g : A, (∀ i, g ∈ S.U i) → g = 0) : @T35Space A S.top := by
  let := S.top
  have : T1Space A := by
    refine t1Space_iff_exists_open.2 fun x y hxy ↦ ?_
    obtain ⟨i, hi⟩ : ∃ i, y - x ∉ S.U i := by
      by_contra! hc
      exact hxy (sub_eq_zero.1 (h0 _ hc)).symm
    exact ⟨_, S.isOpen_translate x i, by simpa using S.zero_mem i, hi⟩
  have : CompletelyRegularSpace A := by
    classical
    refine ⟨fun x K hK hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := S.mem_nhds_iff.1 (hK.isOpen_compl.mem_nhds hx)
    have hc := S.isClopen_translate (h i) x
    refine ⟨fun y ↦ if y ∈ {z | z - x ∈ S.U i} then 0 else 1, ?_, ?_, fun y hy ↦ ?_⟩
    · exact continuous_const.if (fun a ha ↦ by simp [hc.frontier_eq] at ha) continuous_const
    · simpa using S.zero_mem i
    · have : y - x ∉ S.U i := fun hm ↦ hi _ hm (by rwa [show x + (y - x) = y by abel])
      simp [this]
  exact {}

/-- Countably many basic sets give a first-countable topology. -/
theorem firstCountable [Countable ι] : @FirstCountableTopology A S.top := by
  let := S.top
  refine ⟨fun a ↦ ?_⟩
  have hb : (𝓝 a).HasBasis (fun _ : ι ↦ True) fun i ↦ {x | x - a ∈ S.U i} := by
    refine ⟨fun s ↦ S.mem_nhds_iff.trans ?_⟩
    simp only [true_and]
    refine exists_congr fun i ↦ ⟨fun h x hx ↦ ?_, fun h u hu ↦ h ?_⟩
    · have := h _ hx
      rwa [show a + (x - a) = x by abel] at this
    · change a + u - a ∈ S.U i
      rwa [show a + u - a = u by abel]
  exact hb.isCountablyGenerated

/-- The translates of the basic sets with indices satisfying a cofinal condition form a base. -/
theorem isTopologicalBasis (p : ι → Prop) (hp : ∀ i, ∃ j, p j ∧ S.U j ⊆ S.U i) :
    @IsTopologicalBasis A S.top {s | ∃ a j, p j ∧ s = {x | x - a ∈ S.U j}} := by
  let := S.top
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun a s ha hs ↦ ?_
  · rintro _ ⟨a, j, -, rfl⟩
    exact S.isOpen_translate a j
  · obtain ⟨i, hi⟩ := hs a ha
    obtain ⟨j, hj, hji⟩ := hp i
    refine ⟨_, ⟨a, j, hj, rfl⟩, by simpa using S.zero_mem j, fun x hx ↦ ?_⟩
    have := hi _ (hji hx)
    rwa [show a + (x - a) = x by abel] at this

/-- The multiplicative group of a system with jointly continuous addition is a paratopological
group. -/
theorem isParatopologicalGroup (h : ∀ i, ∃ j, ∀ u ∈ S.U j, ∀ v ∈ S.U j, u + v ∈ S.U i) :
    letI := S.top
    IsParatopologicalGroup (Multiplicative A) :=
  S.continuous_add h

/-- The multiplicative group of a system is always a semitopological group. -/
theorem isSemitopologicalGroup :
    letI := S.top
    IsSemitopologicalGroup (Multiplicative A) := by
  let := S.top
  refine ⟨fun g ↦ S.continuous_translate g.toAdd, fun g ↦ ?_⟩
  have : (fun x : Multiplicative A ↦ x * g) = fun x ↦ g * x := funext fun x ↦ mul_comm _ _
  rw [this]
  exact S.continuous_translate g.toAdd

/-- With continuous negation the multiplicative group is a quasitopological group. -/
theorem isQuasitopologicalGroup (h : ∀ i, ∃ j, ∀ u ∈ S.U j, -u ∈ S.U i) :
    letI := S.top
    IsQuasitopologicalGroup (Multiplicative A) :=
  ⟨S.isSemitopologicalGroup, S.continuous_neg h⟩

end System

end TopologyByExample.OpenProblems.Resolved.ZeroNhds
