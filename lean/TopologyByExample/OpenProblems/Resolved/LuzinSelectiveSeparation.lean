/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Theorems.LuzinPairSelection

/-!
# Selective separability of two countable function spaces under CH

On each member of the Luzin pair consider the indicators of finite intersections of
coordinate bounds, with the pointwise topology. Agreement with a fixed function turns
a dense subset into a countable ω-cover unless the function is already present.
The two spaces admit dense selections individually. In their product the full sumset
gives a pair of coordinates defeating any sequence of finite selections.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.LuzinSelectiveSeparation

open Set Filter Topology SelectionPrinciples RecentProgress3Part1
open scoped Cardinal

variable {A B : Set (ℕ → ℤ)}

private def test (A : Set (ℕ → ℤ)) (F : Finset (ℕ × ℕ)) (x : A) : Bool :=
  decide (∀ t ∈ F, (x.val t.1).natAbs ≤ t.2)

private abbrev family (A : Set (ℕ → ℤ)) := range (test A)

private theorem countable (A : Set (ℕ → ℤ)) : Countable (family A) :=
  (countable_range _).to_subtype

private theorem cont (p : family A) : Continuous p.val := by
  obtain ⟨F, heq⟩ := p.property
  rw [← heq]
  apply continuous_iff_continuousAt.mpr
  intro x
  apply tendsto_nhds_of_eventually_eq
  have he : ∀ᶠ y : A in 𝓝 x, ∀ t ∈ F, y.val t.1 = x.val t.1 := by
    refine (eventually_all_finset F).mpr ?_
    intro t _
    have hc : Continuous (fun y : A => y.val t.1) :=
      (continuous_apply _).comp continuous_subtypeVal
    exact hc.continuousAt.preimage_mem_nhds ((isOpen_discrete {x.val t.1}).mem_nhds rfl)
  filter_upwards [he] with y hy
  unfold test
  exact decide_eq_decide.mpr (forall_congr' fun t => forall_congr' fun ht => by rw [hy t ht])

private theorem dense_iff {S : Set (family A)} :
    Dense S ↔ ∀ p : family A, ∀ I : Finset A, ∃ q ∈ S, ∀ x ∈ I, q.val x = p.val x := by
  constructor
  · intro hs p I
    let U := (I : Set A).pi fun x => {p.val x}
    have hu : IsOpen U := isOpen_set_pi I.finite_toSet fun _ _ => isOpen_discrete _
    obtain ⟨q, hq, hq'⟩ := dense_iff_inter_open.mp hs _ (hu.preimage continuous_subtypeVal)
      ⟨p, fun _ _ => rfl⟩
    exact ⟨q, hq', fun x hx => hq x hx⟩
  · intro h
    rw [dense_iff_inter_open]
    rintro U hu ⟨p, hp⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨I, W, hw, hs⟩ := isOpen_pi_iff.mp hv p.val hp
    obtain ⟨q, hq, he⟩ := h p I
    refine ⟨q, hs ?_, hq⟩
    intro x hx
    change q.val x ∈ W x
    rw [he x hx]
    exact (hw x hx).2

private theorem select_at (h : SOne (borelOmegaCovers A) (borelOmegaCovers A))
    (D : ℕ → Set (family A)) (hd : ∀ n, Dense (D n)) (p : family A) :
    ∃ f : ℕ → family A, (∀ n, f n ∈ D n) ∧
      ∀ I : Finset A, ∃ n, ∀ x ∈ I, (f n).val x = p.val x := by
  classical
  by_cases hp : ∃ n, p ∈ D n
  · obtain ⟨m, hm⟩ := hp
    choose f hf using fun n => (dense_iff.mp (hd n) p ∅).imp fun _ h' => h'.1
    refine ⟨fun n => if n = m then p else f n, fun n => ?_, fun _ => ⟨m, by simp⟩⟩
    dsimp only
    split
    · subst n; exact hm
    · exact hf n
  let E (q : family A) := {x | q.val x = p.val x}
  have : Countable (family A) := countable A
  have hc (n) (I : Finset A) : ∃ U ∈ E '' D n, (I : Set A) ⊆ U := by
    obtain ⟨q, hq, he⟩ := dense_iff.mp (hd n) p I
    exact ⟨E q, mem_image_of_mem _ hq, fun x hx => he x hx⟩
  have hcov (n) : E '' D n ∈ borelOmegaCovers A := by
    obtain ⟨U, hu, -⟩ := hc n ∅
    refine ⟨⟨⟨⟨U, hu⟩, fun x => ?_, ?_⟩, hc n⟩, (to_countable _).image _, ?_⟩
    · obtain ⟨V, hv, hs⟩ := hc n {x}
      exact ⟨V, hv, hs (Finset.mem_singleton_self x)⟩
    · rintro ⟨q, hq, he⟩
      have eq : q = p := Subtype.ext (funext fun x => eq_univ_iff_forall.mp he x)
      exact hp ⟨n, eq ▸ hq⟩
    · rintro _ ⟨q, -, rfl⟩
      rw [borel_eq_generateFrom_isClosed]
      exact MeasurableSpace.GenerateMeasurable.basic _ (isClosed_eq (cont q) (cont p))
  obtain ⟨U, hu, hw⟩ := h _ hcov
  choose f hf he using hu
  refine ⟨f, hf, fun I => ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hw.1.finite_subset I
  rw [← he n] at hn
  exact ⟨n, fun x hx => hn hx⟩

private theorem selective (h : SOne (borelOmegaCovers A) (borelOmegaCovers A)) :
    IsSelectivelySeparable (family A) := by
  classical
  have : Countable (family A) := countable A
  have : Nonempty (family A) := ⟨⟨_, mem_range_self ∅⟩⟩
  obtain ⟨p, hp⟩ := exists_surjective_nat (family A)
  intro D hd
  choose f hf he using fun k : ℕ => select_at h (fun n => D (n + k)) (fun _ => hd _) (p k)
  refine ⟨fun n => (Finset.range (n + 1)).image fun k => f k (n - k), ?_, dense_iff.mpr ?_⟩
  · intro n q hq
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hq
    simpa only [Nat.sub_add_cancel (Nat.le_of_lt_succ (Finset.mem_range.mp hk))] using hf k (n - k)
  · intro q I
    obtain ⟨k, rfl⟩ := hp q
    obtain ⟨n, hn⟩ := he k I
    refine ⟨f k n, mem_iUnion.mpr ⟨n + k, Finset.mem_image.mpr ⟨k, ?_, by simp⟩⟩, hn⟩
    simp only [Finset.mem_range]; omega

private def bounded (A : Set (ℕ → ℤ)) (n : ℕ) : Set (family A) :=
  {p | ∃ b : ℕ, ∀ x : A, p.val x = true → (x.val n).natAbs ≤ b}

private theorem dense_bounded (A : Set (ℕ → ℤ)) (n : ℕ) : Dense (bounded A n) := by
  classical
  rw [dense_iff]
  rintro ⟨p, F, rfl⟩ I
  let b := I.sup fun x => (x.val n).natAbs
  let q : family A := ⟨_, mem_range_self (insert (n, b) F)⟩
  refine ⟨q, ⟨b, fun x hx => ?_⟩, fun x hx => ?_⟩
  · exact of_decide_eq_true hx (n, b) (Finset.mem_insert_self _ _)
  · have hb : (x.val n).natAbs ≤ b := Finset.le_sup (f := fun y : A => (y.val n).natAbs) hx
    simp [q, test, hb]

private theorem failure (hs : ∀ z, ∃ x ∈ A, ∃ y ∈ B, x + y = z) :
    ¬ IsSelectivelySeparable (family A × family B) := by
  intro hp
  obtain ⟨F, hf, hd⟩ := hp (fun n => bounded A n ×ˢ bounded B n)
    fun n => (dense_bounded _ n).prod (dense_bounded _ n)
  have h (n : ℕ) (p : ↥(F n)) :
      ∃ b : ℕ, ∀ x : A, ∀ y : B, p.val.1.val x = true → p.val.2.val y = true →
        (x.val n + y.val n).natAbs ≤ b := by
    obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := hf n p.property
    exact ⟨a + b, fun x y hx hy => (Int.natAbs_add_le _ _).trans (Nat.add_le_add
      (ha x hx) (hb y hy))⟩
  choose b hb using h
  let bound (n : ℕ) := (F n).attach.sup (b n)
  obtain ⟨x, hx, y, hy, he⟩ := hs (fun n => ((bound n + 1 : ℕ) : ℤ))
  let U (x : A) := {p : family A | p.val x = true}
  let V (y : B) := {q : family B | q.val y = true}
  have ho {C : Set (ℕ → ℤ)} (z : C) : IsOpen {p : family C | p.val z = true} :=
    (isOpen_discrete {true}).preimage (show Continuous (fun p : family C => p.val z) from
      (continuous_apply z).comp continuous_subtypeVal)
  have hn {C : Set (ℕ → ℤ)} (z : C) : {p : family C | p.val z = true}.Nonempty :=
    ⟨⟨_, mem_range_self ∅⟩, by simp [test]⟩
  obtain ⟨p, ⟨hp₁, hp₂⟩, hp⟩ := dense_iff_inter_open.mp hd
    (U ⟨x, hx⟩ ×ˢ V ⟨y, hy⟩) ((ho _).prod (ho _)) ((hn _).prod (hn _))
  obtain ⟨n, hpn⟩ := mem_iUnion.mp hp
  have hle := (hb n ⟨p, hpn⟩ ⟨x, hx⟩ ⟨y, hy⟩ hp₁ hp₂).trans
    (Finset.le_sup (Finset.mem_attach _ _))
  change ((x + y) n).natAbs ≤ bound n at hle
  rw [he] at hle
  rw [Int.natAbs_natCast] at hle
  exact Nat.not_succ_le_self _ hle

/-- Under CH a pair of countable regular selectively separable spaces can have
a product failing selective separability. This refutes TBE-OP-0547 under CH. -/
theorem not_productive (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) : ¬ CountableRegularMSeparableProductive := by
  intro h
  obtain ⟨A, B, hs, ha, hb⟩ := LuzinPair.exists_borel_pair hc
  exact failure hs (h (family A) (family B) (countable A) inferInstance inferInstance
    (selective ha) (countable B) inferInstance inferInstance (selective hb))

end TopologyByExample.OpenProblems.Resolved.LuzinSelectiveSeparation
