/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import TopologyByExample.Forcing.TreeNormality.Unpredictable
import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.UrysohnsLemma
import all TopologyByExample.Forcing.CoherentNormality.Separation

/-!
# Closed discrete sets of size `ℵ₁` under the unpredictability principle

Let `X` be a normal, locally compact, Fréchet–Urysohn Hausdorff space with a family of `ℵ₁` sets
which contains a set between each compact set and each of its open neighbourhoods. If the
unpredictability principle holds, then each closed discrete set `D` of size at most `ℵ₁` in `X` can
be separated by disjoint open sets.

Choose for the points `d a` of `D`, where `a < ω₁`, open neighbourhoods `O a` whose closures contain
no other points of `D`, each a countable union of compact sets `K a n`, and let `V e` be the union
of the sets `O a` for `a < e`. If the closure of `V e` contains no points of `D` outside `V e`, for
all `e` in a club, then `D` can be separated in countable blocks. Otherwise a sequence in `V e`
converges to a point of `D` outside `V e` for all `e` in a stationary set `E`. Normality gives for
each set `A` an open set `W` which contains the limit points for the members `e` of `A` and whose
closure contains none of the others. For each `a` and `n` one of the `ℵ₁` sets describes the part of
`W` in `K a n`, and the function which chooses it predicts `A` at almost all members of `E`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal Filter

namespace TopologyByExample.CoherentNormality

open OrdinalCombinatorics

variable {X : Type} [TopologicalSpace X] {D : Set X} {d : OmegaOne → X} {O : OmegaOne → Set X}

/-- The union of the sets with index smaller than `e`. -/
private def Below (O : OmegaOne → Set X) (e : OmegaOne) : Set X := ⋃ a < e, O a

omit [TopologicalSpace X] in
private theorem mem_below {e : OmegaOne} {x : X} : x ∈ Below O e ↔ ∃ a < e, x ∈ O a := by
  simp only [Below, mem_iUnion, exists_prop]

/-- Separation in countable blocks. -/
private theorem exists_disjoint_of_closed (hd : range d = D) (hO : ∀ a, IsOpen (O a))
    (hdO : ∀ a, d a ∈ O a) (hOD : ∀ a, ∀ x ∈ D, x ∈ closure (O a) → x = d a)
    (h : OmegaOne → OmegaOne)
    (hh : ∀ e, (∀ b < e, h b < e) → ∀ x ∈ D, x ∈ closure (Below O e) → x ∈ Below O e) :
    ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
      Pairwise (fun x y ↦ Disjoint (U x) (U y)) := by
  classical
  have hne (x : D) : {a | d a = x}.Nonempty := hd ▸ x.property
  let e (x : D) : OmegaOne := wellFounded_lt.min _ (hne x)
  have he (x : D) : d (e x) = x := wellFounded_lt.min_mem _ (hne x)
  have hmin (x : D) (a : OmegaOne) (ha : d a = x) : e x ≤ a :=
    not_lt.mp (wellFounded_lt.not_lt_min _ (show a ∈ {a | d a = x} from ha))
  have hinj : Function.Injective e := fun x y hxy ↦ Subtype.ext (by rw [← he x, hxy, he y])
  -- the start of the block of a point
  have hs (x : D) : ∃ s ≤ e x, (∀ b < s, h b < s) ∧ ∀ c ≤ e x, (∀ b < c, h b < c) → c ≤ s := by
    have hne : {u | ∀ c ≤ e x, (∀ b < c, h b < c) → c ≤ u}.Nonempty := ⟨e x, fun c hc _ ↦ hc⟩
    have hmem := wellFounded_lt.min_mem _ hne
    refine ⟨_, not_lt.mp (wellFounded_lt.not_lt_min _ fun c hc _ ↦ hc), fun b hb ↦ ?_, hmem⟩
    have := mt (fun h ↦ wellFounded_lt.not_lt_min _ (x := b) h) (not_not.mpr hb)
    simp only [mem_ofPred_eq, not_forall, not_le] at this
    obtain ⟨c, hc, hc', hbc⟩ := this
    exact (hc' b hbc).trans_le (hmem c hc hc')
  choose s hse hs hsm using hs
  have hxs (x : D) : x.val ∉ closure (Below O (s x)) := fun hx ↦ by
    obtain ⟨a, ha, hxa⟩ := mem_below.mp (hh _ (hs x) x x.property hx)
    exact (hmin x a (hOD a x x.property (subset_closure hxa)).symm).not_gt (ha.trans_le (hse x))
  have hν (c : OmegaOne) : ∃ ν : OmegaOne → ℕ, InjOn ν (Iic c) :=
    countable_iff_exists_injOn.mp (countable_Iic c)
  choose ν hν using hν
  have hne (g : OmegaOne) : {d | g < d ∧ ∀ b < d, h b < d}.Nonempty := exists_closed h g
  let t (g : OmegaOne) : OmegaOne := wellFounded_lt.min _ (hne g)
  have ht (g : OmegaOne) : g < t g ∧ ∀ b < t g, h b < t g := wellFounded_lt.min_mem _ (hne g)
  let F (x : D) : Set D := {y | e y < t (e x) ∧ ν (t (e x)) (e y) < ν (t (e x)) (e x)}
  have hF (x : D) : (F x).Finite := by
    refine Finite.of_finite_image ((finite_Iio (ν (t (e x)) (e x))).subset ?_)
      (f := ν (t (e x)) ∘ e) fun y hy z hz hyz ↦ hinj (hν _ hy.1.le hz.1.le hyz)
    rintro _ ⟨y, hy, rfl⟩
    exact hy.2
  let U (x : D) : Set X := O (e x) ∩ (closure (Below O (s x)))ᶜ ∩ ⋂ y ∈ F x, (closure (O (e y)))ᶜ
  refine ⟨U, fun x ↦ ⟨((hO _).inter isClosed_closure.isOpen_compl).inter
    ((hF x).isOpen_biInter fun y _ ↦ isClosed_closure.isOpen_compl),
    ⟨by simpa only [he] using hdO (e x), hxs x⟩, mem_iInter₂.mpr fun y hy hx ↦ ?_⟩, ?_⟩
  · obtain rfl : x = y := Subtype.ext ((hOD _ x x.property hx).trans (he y))
    exact hy.2.false
  -- the case of two points in increasing order
  have main {x y : D} (hxy : e x < e y) : Disjoint (U x) (U y) := by
    by_cases hb : t (e x) ≤ e y
    · refine disjoint_left.mpr fun z hzx hzy ↦ hzy.1.2 (subset_closure (mem_below.mpr
        ⟨e x, (ht _).1.trans_le (hsm y _ hb (ht _).2), hzx.1.1⟩))
    · have hyt := not_le.mp hb
      have hte : t (e x) = t (e y) := le_antisymm
        (not_lt.mp (wellFounded_lt.not_lt_min _
          (show _ ∧ _ from ⟨hxy.trans (ht (e y)).1, (ht (e y)).2⟩)))
        (not_lt.mp (wellFounded_lt.not_lt_min _ (show _ ∧ _ from ⟨hyt, (ht (e x)).2⟩)))
      rcases lt_trichotomy (ν (t (e x)) (e x)) (ν (t (e x)) (e y)) with hlt | heq | hlt
      · exact disjoint_left.mpr fun z hzx hzy ↦ mem_iInter₂.mp hzy.2 x
          ⟨hte ▸ (ht _).1, hte ▸ hlt⟩ (subset_closure hzx.1.1)
      · exact (hxy.ne (hν _ (ht _).1.le hyt.le heq)).elim
      · exact disjoint_left.mpr fun z hzx hzy ↦ mem_iInter₂.mp hzx.2 y ⟨hyt, hlt⟩
          (subset_closure hzy.1.1)
  intro x y hxy
  rcases lt_trichotomy (e x) (e y) with h | h | h
  · exact main h
  · exact (hxy (hinj h)).elim
  · exact (main h).symm

/-- Each point has an open neighbourhood which is covered by countably many compact sets and whose
closure contains no other point of a given closed discrete set. -/
private theorem exists_nhd [NormalSpace X] [T2Space X] [LocallyCompactSpace X] (hD : IsClosed D)
    (hd : IsDiscrete D) (x : X) : ∃ (U : Set X) (K : ℕ → Set X), IsOpen U ∧ x ∈ U ∧
      (∀ y ∈ D, y ∈ closure U → y = x) ∧ (∀ n, IsCompact (K n)) ∧ U ⊆ ⋃ n, K n := by
  have hcl : IsClosed (D \ {x}) := isClosed_of_subset_discrete_closed sdiff_subset hd hD
  obtain ⟨C, hC, hxC, hCD⟩ := exists_compact_subset hcl.isOpen_compl
    (show x ∈ (D \ {x})ᶜ from fun h ↦ h.2 rfl)
  obtain ⟨f, hf₀, hf₁, -⟩ := exists_continuous_zero_one_of_isClosed
    (isOpen_interior (s := C)).isClosed_compl (isClosed_singleton (x := x))
    (disjoint_singleton_right.mpr fun h ↦ h hxC)
  have hsub {y : X} (hy : 0 < f y) : y ∈ C := by
    by_contra h
    exact hy.ne' (hf₀ fun h' ↦ h (interior_subset h'))
  refine ⟨{y | 0 < f y}, fun n ↦ {y | 1 / ((n : ℝ) + 1) ≤ f y},
    isOpen_lt continuous_const f.continuous, ?_, fun y hy hyc ↦ ?_, fun n ↦ ?_, fun y hy ↦ ?_⟩
  · have : f x = 1 := hf₁ rfl
    simp [this]
  · by_contra hne
    exact hCD (closure_minimal (fun z hz ↦ hsub hz) hC.isClosed hyc) ⟨hy, hne⟩
  · exact hC.of_isClosed_subset (isClosed_le continuous_const f.continuous) fun y hy ↦
      hsub (Nat.one_div_pos_of_nat.trans_le hy)
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < f y from hy)
    exact mem_iUnion.mpr ⟨n, hn.le⟩

/-- **Separation of closed discrete sets.** Under the unpredictability principle, a closed discrete
set of size at most `ℵ₁` can be separated by disjoint open sets if the space is normal, locally
compact, Hausdorff and Fréchet–Urysohn, and `ℵ₁` sets separate compact sets from the complements of
their open neighbourhoods. -/
theorem UnpredictabilityPrinciple.exists_disjoint_open (hP : UnpredictabilityPrinciple)
    [NormalSpace X] [T2Space X] [LocallyCompactSpace X] [FrechetUrysohnSpace X]
    (B : OmegaOne → Set X)
    (hB : ∀ K U : Set X, IsCompact K → IsOpen U → K ⊆ U → ∃ i, K ⊆ B i ∧ B i ⊆ U)
    (hD : IsClosed D) (hd : IsDiscrete D) (hc : #D ≤ (ℵ₁ : Cardinal.{0})) :
    ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
      Pairwise (fun x y ↦ Disjoint (U x) (U y)) := by
  classical
  rcases D.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact ⟨fun _ ↦ ∅, fun x ↦ x.property.elim, fun x ↦ x.property.elim⟩
  have h1 : #OmegaOne = (ℵ₁ : Cardinal.{0}) := by simp
  obtain ⟨i⟩ : Nonempty (D ↪ OmegaOne) := by rwa [← Cardinal.le_def, h1]
  have : Nonempty D := ⟨⟨x₀, hx₀⟩⟩
  let d (a : OmegaOne) : X := (Function.invFun i a : D)
  have hdr : range d = D := by
    ext x
    refine ⟨fun ⟨a, ha⟩ ↦ ha ▸ Subtype.property _, fun hx ↦ ⟨i ⟨x, hx⟩, ?_⟩⟩
    simp only [d, Function.leftInverse_invFun i.injective _]
  have hdD (a : OmegaOne) : d a ∈ D := Subtype.property _
  choose O K hO hdO hOD hK hOK using fun a ↦ exists_nhd hD hd (d a)
  by_contra hno
  -- the stationary set of the ordinals with a new limit point
  let E : Set OmegaOne := {e | ∃ x ∈ D, x ∈ closure (Below O e) ∧ x ∉ Below O e}
  have hE (h : OmegaOne → OmegaOne) : ∃ e ∈ E, (∃ b, b < e) ∧ ∀ b < e, h b < e := by
    by_contra hE
    refine hno (exists_disjoint_of_closed hdr hO hdO hOD h fun e he x hx hxe ↦ ?_)
    by_contra hxn
    refine hE ⟨e, ⟨x, hx, hxe, hxn⟩, ?_, he⟩
    by_contra h0
    push Not at h0
    have : Below O e = ∅ := eq_empty_of_forall_notMem fun y hy ↦
      let ⟨b, hb, _⟩ := mem_below.mp hy; (h0 b).not_gt hb
    simp [this] at hxe
  have : Nonempty X := ⟨x₀⟩
  choose! x hxD hxc hxn using fun e (he : e ∈ E) ↦ he
  choose! y hyV hyx using fun e (he : e ∈ E) ↦ mem_closure_iff_seq_limit.mp (hxc e he)
  have hy' (e : OmegaOne) (he : e ∈ E) (m : ℕ) : ∃ p : OmegaOne × ℕ, p.1 < e ∧ y e m ∈ K p.1 p.2 :=
    by
    obtain ⟨a, ha, h⟩ := mem_below.mp (hyV e he m)
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hOK a h)
    exact ⟨(a, n), ha, hn⟩
  choose! p hpe hpK using hy'
  obtain ⟨φ⟩ : Nonempty (OmegaOne × ℕ ↪ OmegaOne) := by
    rw [← Cardinal.le_def]
    simp [h1]
  -- the index of a limit point
  have hg (e : OmegaOne) : ∃ a, e ∈ E → d a = x e := by
    by_cases he : e ∈ E
    · obtain ⟨a, ha⟩ : x e ∈ range d := hdr ▸ hxD e he
      exact ⟨a, fun _ ↦ ha⟩
    · exact ⟨e, fun h ↦ (he h).elim⟩
  choose g hg using hg
  have hφ (b : OmegaOne) : ∃ c, ∀ n, φ (b, n) < c := by
    obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_range fun n ↦ φ (b, n))
    exact ⟨c, fun n ↦ hc (mem_range_self n)⟩
  choose q hq using hφ
  obtain ⟨A, hA⟩ := hP E (fun e m c i ↦ c = φ (p e m) ∧ y e m ∈ B i) hE
  -- an open set which contains the limit points for the members of `A`
  let P : Set X := {z | ∃ e ∈ E, e ∈ A ∧ (∀ b < e, g b < e) ∧ x e = z}
  have hPD : P ⊆ D := by
    rintro _ ⟨e, he, -, -, rfl⟩
    exact hxD e he
  have hPc : IsClosed P := isClosed_of_subset_discrete_closed hPD hd hD
  have hPc' : IsClosed (D \ P) := isClosed_of_subset_discrete_closed sdiff_subset hd hD
  obtain ⟨W, hW, hPW, hWD⟩ := normal_exists_closure_subset hPc hPc'.isOpen_compl
    fun z hz h ↦ h.2 hz
  obtain ⟨G, hG, hWG, hGD⟩ := normal_exists_closure_subset isClosed_closure hPc'.isOpen_compl hWD
  choose ρ hρ hρG using fun c : OmegaOne × ℕ ↦ hB (closure W ∩ K c.1 c.2) G
    ((hK c.1 c.2).inter_left isClosed_closure) hG (inter_subset_left.trans hWG)
  obtain ⟨e, he, -, hcl, hcase⟩ := hA (Function.extend φ ρ id) (fun b ↦ max (g b) (q b))
  have hgcl (b) (hb : b < e) : g b < e := (le_max_left _ _).trans_lt (hcl b hb)
  have hans (m : ℕ) : (∃ a < e, a = φ (p e m) ∧ y e m ∈ B (Function.extend φ ρ id a)) ↔
      y e m ∈ B (ρ (p e m)) := by
    constructor
    · rintro ⟨_, -, rfl, h⟩
      rwa [φ.injective.extend_apply] at h
    · intro h
      refine ⟨_, ?_, rfl, by rwa [φ.injective.extend_apply]⟩
      exact ((hq _ (p e m).2).trans_le (le_max_right _ _)).trans (hcl _ (hpe e he m))
  simp only [hans] at hcase
  rcases hcase with ⟨heA, hcase⟩ | ⟨heA, hcase⟩
  · have hev := (hyx e he).eventually (hW.mem_nhds (hPW ⟨e, he, heA, hgcl, rfl⟩))
    obtain ⟨n, hn⟩ := eventually_atTop.mp hev
    obtain ⟨m, hm, h⟩ := hcase n
    exact h (hρ _ ⟨subset_closure (hn m hm.le), hpK e he m⟩)
  · have hxP : x e ∉ P := by
      rintro ⟨e', he', heA', hcl', hxe⟩
      rcases lt_trichotomy e e' with h | rfl | h
      · exact hxn e' he' (mem_below.mpr ⟨g e, hcl' e h, hxe ▸ hg e he ▸ hdO (g e)⟩)
      · exact heA heA'
      · exact hxn e he (mem_below.mpr ⟨g e', hgcl e' h, hxe ▸ hg e' he' ▸ hdO (g e')⟩)
    have hev := (hyx e he).eventually
      (isClosed_closure.isOpen_compl.mem_nhds fun h ↦ hGD h ⟨hxD e he, hxP⟩)
    obtain ⟨n, hn⟩ := eventually_atTop.mp hev
    obtain ⟨m, hm, h⟩ := hcase n
    exact hn m hm.le (subset_closure (hρG _ h))

end TopologyByExample.CoherentNormality
