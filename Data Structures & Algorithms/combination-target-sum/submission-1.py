class Solution:
    def combinationSum(self, nums: List[int], target: int) -> List[List[int]]:
        out = []
        cur = []
        def dfs(nums, cur, target, start):
            if target == 0:
                out.append(cur[:])
                return

            # 2. Try all possible choices
            for i in range(start, len(nums)):
                num = nums[i]

                if num > target:
                    continue

                cur.append(num)
                dfs(nums, cur, target - num, i)
                cur.pop()

        dfs(nums, cur, target, 0)
        return out
